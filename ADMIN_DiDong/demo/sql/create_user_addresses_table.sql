-- SQL Script để tạo bảng user_addresses
-- Chạy script này trong MySQL/phpMyAdmin

CREATE TABLE IF NOT EXISTS `user_addresses` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `recipient_name` varchar(100) NOT NULL COMMENT 'Tên người nhận',
  `phone` varchar(20) NOT NULL COMMENT 'Số điện thoại',
  `address_detail` varchar(255) DEFAULT NULL COMMENT 'Số nhà, tên đường',
  `ward` varchar(100) DEFAULT NULL COMMENT 'Phường/Xã',
  `district` varchar(100) DEFAULT NULL COMMENT 'Quận/Huyện',
  `city` varchar(100) DEFAULT NULL COMMENT 'Tỉnh/Thành phố',
  `full_address` text DEFAULT NULL COMMENT 'Địa chỉ đầy đủ',
  `address_type` varchar(20) DEFAULT 'HOME' COMMENT 'HOME, OFFICE, OTHER',
  `is_default` tinyint(1) DEFAULT 0 COMMENT 'Địa chỉ mặc định',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_user_default` (`user_id`, `is_default`),
  CONSTRAINT `fk_address_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Thêm dữ liệu mẫu (optional)
-- INSERT INTO `user_addresses` (`user_id`, `recipient_name`, `phone`, `address_detail`, `ward`, `district`, `city`, `address_type`, `is_default`) 
-- VALUES (1, 'Nguyễn Văn A', '0901234567', '123 Đường ABC', 'Phường 1', 'Quận 1', 'Thành phố Hồ Chí Minh', 'HOME', 1);

