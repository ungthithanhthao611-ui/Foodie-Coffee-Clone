package com.example.demo.controller;

import com.example.demo.config.VnPayConfig;
import com.example.demo.entity.Order;
import com.example.demo.repository.CartRepository;
import com.example.demo.repository.OrderRepository;
import com.example.demo.service.VnPayLibrary;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.*;

@RestController
@RequestMapping("/api/vnpay")
@CrossOrigin(origins = { "http://localhost:5173", "http://localhost:8081/cart" })
public class VnPayController {

    private final VnPayConfig vnPayConfig;
    private final OrderRepository orderRepository;
    private final CartRepository cartRepository;

    public VnPayController(
            VnPayConfig vnPayConfig,
            OrderRepository orderRepository,
            CartRepository cartRepository) {
        this.vnPayConfig = vnPayConfig;
        this.orderRepository = orderRepository;
        this.cartRepository = cartRepository;
    }

    /*
     * =====================================================
     * 1️⃣ CREATE VNPAY PAYMENT URL
     * =====================================================
     */
    @PostMapping("/create")
    public ResponseEntity<?> createPayment(
            @RequestBody Map<String, Object> body,
            HttpServletRequest request) {

        long amount = Long.parseLong(body.get("amount").toString());
        String orderInfo = body.getOrDefault("orderInfo", "Thanh toan").toString();

        // 🔴 Sử dụng txnRef từ frontend (orderId), hoặc fallback timestamp
        String txnRef = body.containsKey("txnRef")
                ? body.get("txnRef").toString()
                : String.valueOf(System.currentTimeMillis());

        VnPayLibrary vnp = new VnPayLibrary();

        vnp.addRequestData("vnp_Version", vnPayConfig.getVersion());
        vnp.addRequestData("vnp_Command", vnPayConfig.getCommand());
        vnp.addRequestData("vnp_TmnCode", vnPayConfig.getTmnCode());
        vnp.addRequestData("vnp_Amount", String.valueOf(amount * 100)); // 🔴 BẮT BUỘC *100
        vnp.addRequestData("vnp_CurrCode", vnPayConfig.getCurrCode());
        vnp.addRequestData("vnp_TxnRef", txnRef); // ✅ Sử dụng orderId làm txnRef
        vnp.addRequestData("vnp_OrderInfo", orderInfo);
        vnp.addRequestData("vnp_OrderType", "other");
        vnp.addRequestData("vnp_Locale", vnPayConfig.getLocale());
        vnp.addRequestData("vnp_ReturnUrl", vnPayConfig.getReturnUrl());
        vnp.addRequestData("vnp_IpAddr", VnPayLibrary.getIpAddress(request));

        SimpleDateFormat sdf = new SimpleDateFormat("yyyyMMddHHmmss");
        Calendar cal = Calendar.getInstance(TimeZone.getTimeZone("Asia/Ho_Chi_Minh"));
        vnp.addRequestData("vnp_CreateDate", sdf.format(cal.getTime()));
        cal.add(Calendar.MINUTE, 15);
        vnp.addRequestData("vnp_ExpireDate", sdf.format(cal.getTime()));

        String paymentUrl = vnp.createRequestUrl(
                vnPayConfig.getUrl(),
                vnPayConfig.getHashSecret());

        return ResponseEntity.ok(Map.of(
                "success", true,
                "paymentUrl", paymentUrl));
    }

    /*
     * =====================================================
     * 2️⃣ VNPAY RETURN (VERIFY + UPDATE DB + CLEAR CART)
     * =====================================================
     */
    @GetMapping("/return")
    public void vnpayReturn(
            @RequestParam Map<String, String> params,
            HttpServletResponse response) throws IOException {

        // 1️⃣ Lấy chữ ký VNPAY gửi về
        String vnpSecureHash = params.get("vnp_SecureHash");

        // 2️⃣ Remove hash params trước khi verify
        params.remove("vnp_SecureHash");
        params.remove("vnp_SecureHashType");

        // 3️⃣ Sort A–Z
        SortedMap<String, String> sortedParams = new TreeMap<>(params);

        // 4️⃣ Build hashData (KHÔNG encode)
        StringBuilder hashData = new StringBuilder();
        boolean first = true;
        for (var entry : sortedParams.entrySet()) {
            if (!first)
                hashData.append("&");
            first = false;
            hashData.append(entry.getKey()).append("=").append(entry.getValue());
        }

        // 5️⃣ Verify chữ ký
        String calculatedHash = VnPayLibrary.hmacSHA512(
                vnPayConfig.getHashSecret(),
                hashData.toString());

        if (!calculatedHash.equalsIgnoreCase(vnpSecureHash)) {
            response.sendRedirect("http://localhost:8081/cart?payment=fail");
            return;
        }

        // 6️⃣ Check kết quả thanh toán
        String responseCode = params.get("vnp_ResponseCode");
        String txnStatus = params.get("vnp_TransactionStatus");

        if ("00".equals(responseCode) && "00".equals(txnStatus)) {

            String txnRef = params.get("vnp_TxnRef");

            try {
                // 👉 txnRef là orderId được frontend gửi lên
                Long orderId = Long.parseLong(txnRef);

                // ✅ 1. Update payment_status = PAID và order_status = CONFIRMED
                orderRepository.updatePaymentStatus(orderId, "PAID", "CONFIRMED");

                // ✅ 2. Clear cart của user
                Order order = orderRepository.findById(orderId);
                if (order != null && order.getUserId() != null) {
                    Long userId = order.getUserId();
                    Long cartId = cartRepository.findCartIdByUser(userId);
                    if (cartId != null) {
                        cartRepository.clearCartAfterCheckout(cartId);
                    }
                }

            } catch (Exception e) {
                // ⚠️ Payment đã thành công → KHÔNG rollback
                e.printStackTrace();
            }

            response.sendRedirect("http://localhost:8081/payment-success");
            return;
        }

        // ❌ Thanh toán thất bại
        response.sendRedirect("http://localhost:8081/cart?payment=fail");
    }
}
