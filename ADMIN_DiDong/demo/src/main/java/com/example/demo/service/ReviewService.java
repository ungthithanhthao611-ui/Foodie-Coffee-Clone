package com.example.demo.service;

import com.example.demo.entity.Review;
import java.util.List;
import java.util.Map;

public interface ReviewService {

    // Tạo đánh giá mới
    Review createReview(Long productId, Long userId, Long orderId, Integer rating, String comment) throws Exception;

    // Lấy tất cả reviews của sản phẩm
    List<Review> getReviewsByProduct(Long productId) throws Exception;

    // Kiểm tra user đã đánh giá chưa
    boolean hasUserReviewedProduct(Long userId, Long productId, Long orderId) throws Exception;

    // Lấy review summary (average rating + count)
    Map<String, Object> getReviewSummary(Long productId) throws Exception;
}
