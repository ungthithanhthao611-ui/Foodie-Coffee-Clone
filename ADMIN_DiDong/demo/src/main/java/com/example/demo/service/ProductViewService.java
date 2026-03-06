package com.example.demo.service;

import com.example.demo.entity.Product;
import com.example.demo.entity.ProductView;
import com.example.demo.repository.ProductRepository;
import com.example.demo.repository.ProductViewRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class ProductViewService {

    @Autowired
    private ProductViewRepository productViewRepository;

    @Autowired
    private ProductRepository productRepository;

    /**
     * Ghi nhận lượt xem sản phẩm
     * - Nếu đã xem trước đó: cập nhật thời gian
     * - Nếu chưa xem: tạo mới
     */
    @Transactional
    public void recordView(Long userId, Long productId) {
        Optional<ProductView> existing = productViewRepository.findByUserIdAndProductId(userId, productId);

        if (existing.isPresent()) {
            // Đã xem trước đó -> cập nhật thời gian
            ProductView view = existing.get();
            view.setViewedAt(LocalDateTime.now());
            productViewRepository.save(view);
        } else {
            // Chưa xem -> tạo mới
            ProductView newView = new ProductView(userId, productId);
            productViewRepository.save(newView);
        }
    }

    /**
     * Lấy danh sách sản phẩm đã xem gần đây của user
     * Trả về tối đa limit sản phẩm
     */
    public List<Product> getRecentlyViewed(Long userId, int limit) {
        List<ProductView> views = productViewRepository.findRecentByUserId(userId);

        // ProductRepository.findById trả về Product trực tiếp (không phải Optional)
        return views.stream()
                .limit(limit)
                .map(view -> productRepository.findById(view.getProductId()))
                .filter(product -> product != null)
                .collect(Collectors.toList());
    }

    /**
     * Xóa toàn bộ lịch sử xem của user
     */
    @Transactional
    public void clearHistory(Long userId) {
        productViewRepository.deleteAllByUserId(userId);
    }

    /**
     * Đếm số sản phẩm đã xem
     */
    public long countViewed(Long userId) {
        return productViewRepository.countByUserId(userId);
    }
}
