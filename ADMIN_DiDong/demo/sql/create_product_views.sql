-- =============================================
-- BẢNG LƯU LỊCH SỬ XEM SẢN PHẨM
-- =============================================
-- Chạy SQL này trong phpMyAdmin

CREATE TABLE IF NOT EXISTS product_views (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    viewed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    -- Foreign Keys
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES product(id) ON DELETE CASCADE,
    
    -- Mỗi user chỉ có 1 record cho mỗi product (cập nhật thời gian nếu xem lại)
    UNIQUE KEY unique_user_product (user_id, product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Index để tối ưu truy vấn
CREATE INDEX idx_user_viewed ON product_views(user_id, viewed_at DESC);
