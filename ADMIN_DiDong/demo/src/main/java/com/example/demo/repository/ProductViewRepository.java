package com.example.demo.repository;

import com.example.demo.entity.ProductView;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Repository
public interface ProductViewRepository extends JpaRepository<ProductView, Long> {

    /**
     * Tìm record xem sản phẩm của user
     */
    Optional<ProductView> findByUserIdAndProductId(Long userId, Long productId);

    /**
     * Lấy danh sách sản phẩm đã xem của user (mới nhất trước)
     * Giới hạn 20 sản phẩm gần nhất
     */
    @Query("SELECT pv FROM ProductView pv WHERE pv.userId = :userId ORDER BY pv.viewedAt DESC")
    List<ProductView> findRecentByUserId(@Param("userId") Long userId);

    /**
     * Xóa lịch sử xem của user (nếu cần)
     */
    @Modifying
    @Transactional
    @Query("DELETE FROM ProductView pv WHERE pv.userId = :userId")
    void deleteAllByUserId(@Param("userId") Long userId);

    /**
     * Đếm số sản phẩm đã xem của user
     */
    long countByUserId(Long userId);
}
