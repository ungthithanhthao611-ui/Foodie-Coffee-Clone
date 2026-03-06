-- ========================================
-- DEBUG: KIỂM TRA VÀ FIX GIFT FEATURE
-- ========================================

-- 1. XEM GIỎ HÀNG HIỆN TẠI
SELECT 'CURRENT CART ITEMS:' AS step;
SELECT ci.cart_item_id, ci.product_id, p.title, ci.quantity, ci.is_gift, ci.linked_product_id
FROM cart_items ci
JOIN product p ON ci.product_id = p.id
WHERE ci.cart_id = (SELECT cart_id FROM carts WHERE user_id = 1);

-- 2. XEM SẢN PHẨM TÚI
SELECT 'BAG PRODUCT:' AS step;
SELECT id, title, price FROM product WHERE title LIKE '%Túi%';

-- 3. XOÁ GIỎ HÀNG CŨ (ĐỂ TEST LẠI)
SELECT 'CLEARING OLD CART...' AS step;
DELETE FROM cart_items WHERE cart_id = (SELECT cart_id FROM carts WHERE user_id = 1);
UPDATE carts SET total_price = 0 WHERE user_id = 1;

-- 4. XÁC NHẬN GIỎ HÀNG ĐÃ TRỐNG
SELECT 'CART AFTER CLEAR:' AS step;
SELECT COUNT(*) AS remaining_items FROM cart_items WHERE cart_id = (SELECT cart_id FROM carts WHERE user_id = 1);

-- ========================================
-- SAU KHI CHẠY SCRIPT NÀY:
-- 1. Vào app mobile/web
-- 2. Thêm sản phẩm Combo vào giỏ hàng (LẦN MỚI)
-- 3. Chạy query sau để kiểm tra:
--    SELECT * FROM cart_items WHERE cart_id = (SELECT cart_id FROM carts WHERE user_id = 1);
-- 4. Phải thấy 2 items: 1 Combo + 1 Túi (is_gift=1)
-- ========================================
