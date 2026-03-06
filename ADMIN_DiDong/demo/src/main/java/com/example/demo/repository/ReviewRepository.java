package com.example.demo.repository;

import com.example.demo.entity.Review;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Repository
public class ReviewRepository {

    private final DataSource dataSource;

    public ReviewRepository(DataSource dataSource) {
        this.dataSource = dataSource;
    }

    // 1. Tạo đánh giá mới
    public Review createReview(Long productId, Long userId, Long orderId, Integer rating, String comment)
            throws SQLException {
        String sql = "INSERT INTO reviews (product_id, user_id, order_id, rating, comment) VALUES (?, ?, ?, ?, ?)";

        try (Connection c = dataSource.getConnection();
                PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setLong(1, productId);
            ps.setLong(2, userId);
            ps.setLong(3, orderId);
            ps.setInt(4, rating);
            ps.setString(5, comment);

            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                Review review = new Review();
                review.setReviewId(rs.getLong(1));
                review.setProductId(productId);
                review.setUserId(userId);
                review.setOrderId(orderId);
                review.setRating(rating);
                review.setComment(comment);
                return review;
            }
            throw new SQLException("Failed to create review");
        }
    }

    // 2. Lấy tất cả reviews của 1 sản phẩm
    public List<Review> getReviewsByProduct(Long productId) throws SQLException {
        String sql = "SELECT r.*, u.name as user_name " +
                "FROM reviews r " +
                "LEFT JOIN users u ON r.user_id = u.id " +
                "WHERE r.product_id = ? " +
                "ORDER BY r.created_at DESC";

        try (Connection c = dataSource.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setLong(1, productId);
            ResultSet rs = ps.executeQuery();

            List<Review> reviews = new ArrayList<>();
            while (rs.next()) {
                Review review = mapReview(rs);
                reviews.add(review);
            }
            return reviews;
        }
    }

    // 3. Kiểm tra user đã đánh giá sản phẩm trong order này chưa
    public boolean hasUserReviewedProduct(Long userId, Long productId, Long orderId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM reviews WHERE user_id = ? AND product_id = ? AND order_id = ?";

        try (Connection c = dataSource.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setLong(1, userId);
            ps.setLong(2, productId);
            ps.setLong(3, orderId);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            return false;
        }
    }

    // 4. Lấy review của user cho sản phẩm trong order
    public Review getReviewByUserProductOrder(Long userId, Long productId, Long orderId) throws SQLException {
        String sql = "SELECT r.*, u.name as user_name " +
                "FROM reviews r " +
                "LEFT JOIN users u ON r.user_id = u.id " +
                "WHERE r.user_id = ? AND r.product_id = ? AND r.order_id = ?";

        try (Connection c = dataSource.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setLong(1, userId);
            ps.setLong(2, productId);
            ps.setLong(3, orderId);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapReview(rs);
            }
            return null;
        }
    }

    // 5. Tính rating trung bình của sản phẩm
    public Double getAverageRating(Long productId) throws SQLException {
        String sql = "SELECT AVG(rating) as avg_rating FROM reviews WHERE product_id = ?";

        try (Connection c = dataSource.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setLong(1, productId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getDouble("avg_rating");
            }
            return 0.0;
        }
    }

    // 6. Đếm số lượng reviews của sản phẩm
    public int getReviewCount(Long productId) throws SQLException {
        String sql = "SELECT COUNT(*) as count FROM reviews WHERE product_id = ?";

        try (Connection c = dataSource.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setLong(1, productId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt("count");
            }
            return 0;
        }
    }

    // Helper: Map ResultSet to Review object
    private Review mapReview(ResultSet rs) throws SQLException {
        Review review = new Review();
        review.setReviewId(rs.getLong("review_id"));
        review.setProductId(rs.getLong("product_id"));
        review.setUserId(rs.getLong("user_id"));
        review.setOrderId(rs.getLong("order_id"));
        review.setRating(rs.getInt("rating"));
        review.setComment(rs.getString("comment"));

        Timestamp createdAt = rs.getTimestamp("created_at");
        if (createdAt != null) {
            review.setCreatedAt(createdAt.toLocalDateTime());
        }

        Timestamp updatedAt = rs.getTimestamp("updated_at");
        if (updatedAt != null) {
            review.setUpdatedAt(updatedAt.toLocalDateTime());
        }

        // Extra fields
        String userName = rs.getString("user_name");
        if (userName != null) {
            review.setUserName(userName);
        }

        return review;
    }
}
