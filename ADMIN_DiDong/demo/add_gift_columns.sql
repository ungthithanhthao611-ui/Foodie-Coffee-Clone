-- ======================================
-- THÊM CỘT CHO TÍNH NĂNG QUÀ TẶNG TÚI
-- ======================================

-- Thêm cột is_gift để đánh dấu sản phẩm quà tặng
ALTER TABLE cart_items 
ADD COLUMN is_gift BOOLEAN DEFAULT FALSE AFTER discount;

-- Thêm cột linked_product_id để liên kết túi với sản phẩm combo
ALTER TABLE cart_items 
ADD COLUMN linked_product_id BIGINT NULL AFTER is_gift;

-- Tạo index để tăng hiệu suất query
CREATE INDEX idx_cart_items_linked_product ON cart_items(linked_product_id);

-- ==================================================
-- TẠO SẢN PHẨM TÚI TOTE (NẾU CHƯA CÓ)
-- ==================================================
-- Kiểm tra xem đã có sản phẩm "Túi" chưa, nếu chưa thì tạo
INSERT INTO product (title, description, price, price_root, photo, category_id, stock_quantity)
SELECT 
    'Túi Tote Canvas',
    'Túi tote canvas miễn phí khi mua Combo - Chất liệu canvas cao cấp, bền đẹp',
    0,
    0,
    'tui-tote.jpg',
    1, -- Thay đổi category_id nếu cần
    999999
WHERE NOT EXISTS (
    SELECT 1 FROM product WHERE title LIKE '%Túi%' AND price = 0
);

-- Kiểm tra kết quả
SELECT * FROM product WHERE title LIKE '%Túi%';
