-- Migration: Create orders_cancel table for api_di_dong database
-- Purpose: Store cancel order reasons and timestamps

USE `api_di_dong`;

CREATE TABLE IF NOT EXISTS `orders_cancel` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `reason` varchar(500) NOT NULL,
  `cancelled_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_user_id` (`user_id`),
  CONSTRAINT `fk_orders_cancel_order` 
    FOREIGN KEY (`order_id`) 
    REFERENCES `orders` (`order_id`) 
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Lưu lý do và thời gian hủy đơn hàng';
