package com.example.demo.repository;

import com.example.demo.entity.UserAddress;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface UserAddressRepository extends JpaRepository<UserAddress, Long> {

    // Lấy tất cả địa chỉ của user
    List<UserAddress> findByUserIdOrderByIsDefaultDescCreatedAtDesc(Long userId);

    // Lấy địa chỉ mặc định của user
    Optional<UserAddress> findByUserIdAndIsDefaultTrue(Long userId);

    // Đếm số địa chỉ của user
    long countByUserId(Long userId);

    // Bỏ tất cả địa chỉ mặc định của user (để set địa chỉ mới làm mặc định)
    @Modifying
    @Query("UPDATE UserAddress a SET a.isDefault = false WHERE a.userId = :userId")
    void clearDefaultAddress(@Param("userId") Long userId);

    // Xóa địa chỉ theo id và userId (bảo mật - chỉ xóa địa chỉ của chính user đó)
    void deleteByIdAndUserId(Long id, Long userId);
}
