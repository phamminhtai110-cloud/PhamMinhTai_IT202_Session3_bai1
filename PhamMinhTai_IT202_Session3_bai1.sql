-- =====================================================
-- [Vận dụng cơ bản 1]
-- Thảm họa "Đồng giá toàn siêu thị"
-- =====================================================

-- =====================================================
-- PHÂN TÍCH LỖI
-- =====================================================

-- Nhân viên thực tập đã viết:

/*
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9;
*/

-- Lỗi nghiêm trọng:
-- thiếu mệnh đề WHERE

-- Vì không có WHERE
-- nên SQL cập nhật TOÀN BỘ dữ liệu trong bảng

-- Kết quả:
-- tất cả sản phẩm đều bị giảm giá 10%
-- bao gồm:
-- - Rau
-- - Sữa
-- - Thực phẩm
-- - Điện tử
-- ...

-- Đây là lỗi UPDATE rất nguy hiểm
-- thường gọi là:
-- "UPDATE không WHERE"


-- =====================================================
-- YÊU CẦU NGHIỆP VỤ
-- =====================================================

-- Chỉ giảm giá cho:
-- Category = 'Electronics'


-- =====================================================
-- SCRIPT ĐÚNG
-- =====================================================

UPDATE Products
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';


-- =====================================================
-- KIỂM TRA KẾT QUẢ
-- =====================================================

SELECT *
FROM Products;


-- =====================================================
-- KẾT QUẢ MONG MUỐN
-- =====================================================

-- Electronics:
-- - iPhone 15
-- - Samsung Refrigerator
-- => giảm 10%

-- Food:
-- - Water Spinach
-- - Filtered Fresh Milk 4
-- => giữ nguyên giá