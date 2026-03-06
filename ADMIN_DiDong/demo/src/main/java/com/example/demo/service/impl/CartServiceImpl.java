package com.example.demo.service.impl;

import com.example.demo.dto.cart.AddToCartRequest;
import com.example.demo.entity.Product;
import com.example.demo.repository.CartRepository;
import com.example.demo.service.CartService;
import com.example.demo.service.ProductService;
import org.springframework.stereotype.Service;
import java.util.Map;

@Service
public class CartServiceImpl implements CartService {
    private final CartRepository cartRepository;
    private final ProductService productService;

    public CartServiceImpl(CartRepository cartRepository, ProductService productService) {
        this.cartRepository = cartRepository;
        this.productService = productService;
    }

    @Override
    public void addToCart(AddToCartRequest request) {
        try {
            Long cartId = cartRepository.findCartIdByUser(request.getUserId());
            if (cartId == null) {
                cartId = cartRepository.createCart(request.getUserId());
            }

            Integer currentQty = cartRepository.findCartItemQty(cartId, request.getProductId());

            if (currentQty == null) {
                // Lấy giá từ sản phẩm để đảm bảo chính xác
                Product product = productService.getById(request.getProductId());
                if (product == null) {
                    throw new RuntimeException("Sản phẩm không tồn tại");
                }
                double price = product.getPrice();
                double disc = request.getDiscount() != null ? request.getDiscount() : 0.0;

                cartRepository.insertCartItem(
                        cartId, request.getProductId(), request.getQuantity(), price, disc);

                // 🎁 TẶNG TÚI CHO COMBO: Kiểm tra nếu tên sản phẩm chứa "Combo"
                try {
                    if (product.getTitle() != null && product.getTitle().toLowerCase().contains("combo")) {
                        System.out.println("🎁 Phát hiện Combo: " + product.getTitle());
                        Long bagProductId = findBagProductId();
                        System.out.println("🎁 Bag ID: " + bagProductId);
                        if (bagProductId != null) {
                            cartRepository.insertGiftItem(cartId, bagProductId, request.getQuantity(),
                                    request.getProductId());
                            System.out.println("✅ Đã thêm túi!");
                        } else {
                            System.err.println("⚠️ Không tìm thấy sản phẩm túi!");
                        }
                    }
                } catch (Exception giftEx) {
                    System.err.println("❌ LỖI thêm túi: " + giftEx.getMessage());
                    giftEx.printStackTrace();
                    // Không throw, để user vẫn mua được combo
                }
            } else {
                int newQty = currentQty + request.getQuantity();
                cartRepository.updateCartItem(cartId, request.getProductId(), newQty);

                // 🎁 Cập nhật số lượng túi nếu đây là combo
                try {
                    Product product = productService.getById(request.getProductId());
                    if (product != null && product.getTitle() != null
                            && product.getTitle().toLowerCase().contains("combo")) {
                        cartRepository.updateGiftQuantity(cartId, request.getProductId(), newQty);
                    }
                } catch (Exception giftEx) {
                    System.err.println("❌ LỖI cập nhật túi: " + giftEx.getMessage());
                    // Không throw
                }
            }
            cartRepository.updateTotalPrice(cartId);
        } catch (Exception e) {
            e.printStackTrace(); // In lỗi ra Console để debug
            throw new RuntimeException("Lỗi Backend: " + e.getMessage());
        }
    }

    // 🎁 Helper: Tìm product ID của túi tote
    private Long findBagProductId() {
        try {
            // Tìm sản phẩm có tên chứa "Túi" và giá = 0
            Product bag = productService.findBagProduct();
            return bag != null ? bag.getId() : null;
        } catch (Exception e) {
            System.err.println("Không tìm thấy sản phẩm túi: " + e.getMessage());
            return null;
        }
    }

    @Override
    public Map<String, Object> getCartByUser(Long userId) {
        try {
            return cartRepository.getCartByUser(userId);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    public void removeItem(Long userId, Long productId) {
        try {
            Long cartId = cartRepository.findCartIdByUser(userId);
            if (cartId == null) {
                throw new RuntimeException("Người dùng không có giỏ hàng");
            }
            // Check if item exists
            Integer qty = cartRepository.findCartItemQty(cartId, productId);
            if (qty == null) {
                throw new RuntimeException("Sản phẩm không có trong giỏ hàng");
            }
            cartRepository.deleteCartItem(cartId, productId);
            cartRepository.updateTotalPrice(cartId);
        } catch (Exception e) {
            e.printStackTrace(); // In lỗi ra Console để debug
            throw new RuntimeException("Lỗi Backend: " + e.getMessage());
        }
    }

    @Override
    public Map<String, Object> getCartById(Long cartId) {
        try {
            return cartRepository.getCartDetailById(cartId);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}