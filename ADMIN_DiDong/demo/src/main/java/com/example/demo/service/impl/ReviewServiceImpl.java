package com.example.demo.service.impl;

import com.example.demo.entity.Review;
import com.example.demo.entity.Order;
import com.example.demo.repository.ReviewRepository;
import com.example.demo.repository.OrderRepository;
import com.example.demo.service.ReviewService;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class ReviewServiceImpl implements ReviewService {

    private final ReviewRepository reviewRepository;
    private final OrderRepository orderRepository;

    public ReviewServiceImpl(ReviewRepository reviewRepository, OrderRepository orderRepository) {
        this.reviewRepository = reviewRepository;
        this.orderRepository = orderRepository;
    }

    @Override
    public Review createReview(Long productId, Long userId, Long orderId, Integer rating, String comment)
            throws Exception {
        // Kiểm tra order tồn tại và thuộc về user
        Order order = orderRepository.findById(orderId);
        if (order == null) {
            throw new Exception("Order not found");
        }

        if (!order.getUserId().equals(userId)) {
            throw new Exception("Order does not belong to this user");
        }

        // Kiểm tra order đã hoàn thành chưa (COMPLETED)
        if (!"COMPLETED".equals(order.getOrderStatus())) {
            throw new Exception("Can only review completed orders");
        }

        // Kiểm tra đã đánh giá chưa
        if (reviewRepository.hasUserReviewedProduct(userId, productId, orderId)) {
            throw new Exception("You have already reviewed this product");
        }

        // Validate rating
        if (rating < 1 || rating > 5) {
            throw new Exception("Rating must be between 1 and 5");
        }

        // Tạo review
        return reviewRepository.createReview(productId, userId, orderId, rating, comment);
    }

    @Override
    public List<Review> getReviewsByProduct(Long productId) throws Exception {
        return reviewRepository.getReviewsByProduct(productId);
    }

    @Override
    public boolean hasUserReviewedProduct(Long userId, Long productId, Long orderId) throws Exception {
        return reviewRepository.hasUserReviewedProduct(userId, productId, orderId);
    }

    @Override
    public Map<String, Object> getReviewSummary(Long productId) throws Exception {
        Double avgRating = reviewRepository.getAverageRating(productId);
        int count = reviewRepository.getReviewCount(productId);

        Map<String, Object> summary = new HashMap<>();
        summary.put("averageRating", avgRating != null ? Math.round(avgRating * 10.0) / 10.0 : 0.0);
        summary.put("reviewCount", count);

        return summary;
    }
}
