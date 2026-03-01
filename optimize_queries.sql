-- ============================================================
-- Tối ưu hiệu suất truy vấn - AKI Shop
-- Ngày tạo: 2025
-- Mô tả: Thêm các chỉ mục (index) còn thiếu cho bảng san_pham
--        để tăng tốc các câu truy vấn phổ biến.
-- ============================================================

-- 1. Chỉ mục trên gia_khuyen_mai
--    Tăng tốc WHERE gia_khuyen_mai > 0 và WHERE gia_khuyen_mai = 0
--    (dùng trong index.php - trang chủ sản phẩm khuyến mãi / sản phẩm mới)
ALTER TABLE `san_pham`
    ADD INDEX `idx_san_pham_gia_khuyen_mai` (`gia_khuyen_mai`);

-- 2. Chỉ mục trên created_at
--    Tăng tốc ORDER BY created_at DESC trong tất cả trang danh sách sản phẩm
--    (index.php, shop.php, sproduct.php)
ALTER TABLE `san_pham`
    ADD INDEX `idx_san_pham_created_at` (`created_at`);

-- 3. Chỉ mục kết hợp (id_danhmuc, created_at)
--    Tăng tốc truy vấn sản phẩm liên quan trong sproduct.php:
--    WHERE id_danhmuc = ? AND id_sanpham != ? ORDER BY created_at DESC LIMIT 4
--    (bao gồm chỉ mục đơn id_danhmuc đã có, thêm created_at giúp tránh filesort)
ALTER TABLE `san_pham`
    ADD INDEX `idx_san_pham_danhmuc_created` (`id_danhmuc`, `created_at`);
