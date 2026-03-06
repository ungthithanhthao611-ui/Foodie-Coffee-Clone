-- Migration: Create orders_cancel table
-- Purpose: Store cancel order reasons and timestamps

CREATE TABLE IF NOT EXISTS `orders_cancel` (
  `id` BIGINT AUTO_INCREMENT PRIMARY KEY,
  `order_id` BIGINT NOT NULL,
  `user_id` BIGINT NULL,
  `reason` VARCHAR(500) NOT NULL,
  `cancelled_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX `idx_order_id` (`order_id`),
  INDEX `idx_user_id` (`user_id`),
  FOREIGN KEY (`order_id`) REFERENCES `orders`(`order_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Add comment to table
ALTER TABLE `orders_cancel` COMMENT = 'Lưu lý do và thời gian hủy đơn hàng';
