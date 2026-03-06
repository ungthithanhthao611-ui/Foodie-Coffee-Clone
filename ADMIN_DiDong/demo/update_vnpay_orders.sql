-- Script để cập nhật các đơn hàng VNPAY cũ
-- Các đơn hàng có total_amount = 0 thường là đã thanh toán qua VNPAY

-- 1. Cập nhật các đơn hàng 0đ thành VNPAY và PAID
UPDATE orders 
SET payment_method = 'VNPAY',
    payment_status = 'PAID',
    order_status = 'CONFIRMED'
WHERE total_amount = 0 
  AND order_status IN ('PROCESSING', 'PENDING', 'CREATED')
  AND payment_method = 'COD';

-- 2. Kiểm tra kết quả
SELECT 
    order_id,
    total_amount,
    payment_method,
    payment_status,
    order_status,
    order_date
FROM orders
WHERE total_amount = 0
ORDER BY order_date DESC
LIMIT 20;

-- 3. Nếu có đơn hàng VNPAY với total_amount > 0 cũng bị sai, update chúng:
-- (Uncomment dòng dưới nếu cần)
/*
UPDATE orders 
SET payment_status = 'PAID',
    order_status = 'CONFIRMED'
WHERE payment_method = 'VNPAY'
  AND payment_status = 'UNPAID'
  AND order_status = 'PROCESSING';
*/

-- 4. Xem tất cả payment methods và statuses để kiểm tra
SELECT 
    payment_method,
    payment_status,
    order_status,
    COUNT(*) as count
FROM orders
GROUP BY payment_method, payment_status, order_status
ORDER BY payment_method, payment_status, order_status;
