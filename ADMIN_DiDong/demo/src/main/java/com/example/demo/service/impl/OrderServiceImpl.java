package com.example.demo.service.impl;

import com.example.demo.dto.cart.CheckoutRequest;
import com.example.demo.entity.Order;
import com.example.demo.entity.Voucher;
import com.example.demo.repository.CartRepository;
import com.example.demo.repository.OrderRepository;
import com.example.demo.repository.VoucherRepository;
import com.example.demo.service.OrderService;
import com.example.demo.service.VoucherService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.Map;

@Service
public class OrderServiceImpl implements OrderService {

    private final CartRepository cartRepository;
    private final OrderRepository orderRepository;
    private final VoucherService voucherService;
    private final VoucherRepository voucherRepository;
    private final com.example.demo.repository.ProductRepository productRepository; // Add this

    public OrderServiceImpl(CartRepository cartRepository, OrderRepository orderRepository,
            VoucherService voucherService, VoucherRepository voucherRepository,
            com.example.demo.repository.ProductRepository productRepository) { // Add this
        this.cartRepository = cartRepository;
        this.orderRepository = orderRepository;
        this.voucherService = voucherService;
        this.voucherRepository = voucherRepository;
        this.productRepository = productRepository;
    }

    @Override
    @Transactional
    public Long checkout(CheckoutRequest request) {
        try {
            Long cartId = cartRepository.findCartIdByUser(request.getUserId());
            if (cartId == null)
                throw new RuntimeException("Giỏ hàng trống");

            double total = cartRepository.getCartTotal(cartId);
            double discountAmount = 0.0;
            Long voucherId = null;

            if (request.getVoucherCode() != null && !request.getVoucherCode().isEmpty()) {
                discountAmount = voucherService.calculateDiscount(request.getVoucherCode(), total);
                Voucher v = voucherRepository.findByCode(request.getVoucherCode()).orElse(null);
                if (v != null) {
                    voucherId = v.getId();
                    voucherService.useVoucher(request.getUserId(), request.getVoucherCode());
                }
            }

            double finalTotal = total - discountAmount;

            // Lấy email nếu request không có
            String email = request.getEmail();
            if (email == null || email.isEmpty()) {
                email = orderRepository.getUserEmailById(request.getUserId());
            }

            // Xác định payment method và status
            String paymentMethod = request.getPaymentMethod();
            if (paymentMethod == null || paymentMethod.isEmpty()) {
                paymentMethod = "COD"; // Default
            }

            // ✅ Xác định payment status dựa trên phương thức thanh toán
            String paymentStatus = "UNPAID"; // Mặc định chưa thanh toán (COD)

            // VNPay và MoMo là thanh toán online → đã thanh toán
            if ("VNPAY".equals(paymentMethod) || "MOMO".equals(paymentMethod)) {
                paymentStatus = "PAID"; // ✅ Thanh toán online = Đã thanh toán
            }

            // Xác định order status dựa trên payment method
            String orderStatus = "PENDING"; // Default for COD
            if ("VNPAY".equals(paymentMethod) || "MOMO".equals(paymentMethod)) {
                orderStatus = "CONFIRMED"; // ✅ Thanh toán online = Xác nhận ngay
            }

            // Tạo order với đầy đủ thông tin
            Long orderId = orderRepository.createOrder(
                    request.getUserId(),
                    email,
                    finalTotal,
                    orderStatus,
                    request.getName(),
                    request.getPhone(),
                    request.getAddress(),
                    voucherId,
                    discountAmount,
                    paymentMethod,
                    paymentStatus);

            List<Map<String, Object>> cartItems = cartRepository.getCartItemsForCheckout(cartId);
            for (Map<String, Object> item : cartItems) {
                orderRepository.insertOrderItem(
                        orderId,
                        (Long) item.get("product_id"),
                        (Integer) item.get("quantity"),
                        (Double) item.get("product_price"),
                        (Double) item.get("discount"));

                // Trừ tồn kho
                productRepository.updateStock((Long) item.get("product_id"), (Integer) item.get("quantity"));
            }

            // ✅ Xóa giỏ hàng sau khi checkout thành công (cho tất cả phương thức)
            cartRepository.clearCartAfterCheckout(cartId);

            return orderId; // ✅ Trả về orderId
        } catch (Exception e) {
            throw new RuntimeException("Checkout failed: " + e.getMessage(), e);
        }
    }

    @Override
    public List<Order> getAllOrders() {
        return orderRepository.findAll();
    }

    // ✅ IMPLEMENT HÀM LẤY CHI TIẾT THEO ID (QUAN TRỌNG)
    @Override
    public Order getById(Long id) {
        Order order = orderRepository.findById(id);
        if (order == null) {
            throw new RuntimeException("Không tìm thấy đơn hàng ID: " + id);
        }
        return order;
    }

    @Override
    public void updateOrderStatus(Long orderId, String newStatus) {
        orderRepository.updateStatus(orderId, newStatus);
    }

    @Override
    public List<OrderRepository.OrderItemDetail> getOrderItems(Long orderId) {
        return orderRepository.getOrderItems(orderId);
    }

    @Override
    public List<Order> getOrdersByUser(Long userId, String status) {
        return orderRepository.findByUser(userId, status);
    }

    // ✅ IMPLEMENT METHOD MỚI: Lấy orders theo status only
    @Override
    public List<Order> getOrdersByStatus(String status) {
        return orderRepository.findByStatus(status);
    }

    // ✅ IMPLEMENT METHOD MỚI: Lấy orders theo cả userId và status
    @Override
    public List<Order> getOrdersByUserAndStatus(Long userId, String status) {
        return orderRepository.findByUser(userId, status);
    }

    @Override
    @Transactional
    public void cancelOrder(Long orderId, String reason) {
        // Validate reason
        if (reason == null || reason.trim().isEmpty()) {
            throw new IllegalArgumentException("Lý do hủy đơn không được để trống");
        }

        Order order = orderRepository.findById(orderId);
        if (order == null) {
            throw new RuntimeException("Đơn hàng không tồn tại (ID: " + orderId + ")");
        }

        String currentStatus = order.getOrderStatus();

        // Idempotency: Nếu đã hủy rồi thì không làm gì cả, trả về thành công
        if ("CANCELLED".equalsIgnoreCase(currentStatus)) {
            return;
        }

        // Chỉ cho hủy khi trạng thái là PENDING, CREATED, hoặc CONFIRMED
        if (!"PENDING".equalsIgnoreCase(currentStatus) &&
                !"CREATED".equalsIgnoreCase(currentStatus) &&
                !"CONFIRMED".equalsIgnoreCase(currentStatus)) {
            throw new RuntimeException("Không thể hủy đơn hàng đang ở trạng thái: " + currentStatus);
        }

        try {
            // Update status first
            orderRepository.updateStatus(orderId, "CANCELLED");

            // Then record cancel reason
            try {
                orderRepository.recordOrderCancel(orderId, order.getUserId(), reason);
            } catch (Exception e) {
                // Log error but don't fail the whole transaction
                // Order is already cancelled, just the cancel record might be missing
                System.err.println("Warning: Could not record cancel reason: " + e.getMessage());
                e.printStackTrace();
            }
        } catch (Exception e) {
            // Log thực tế lỗi hệ thống
            e.printStackTrace();
            throw new RuntimeException("Lỗi hệ thống khi cập nhật hủy đơn: " + e.getMessage());
        }
    }
}