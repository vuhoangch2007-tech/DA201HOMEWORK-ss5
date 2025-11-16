-- 1. Các đơn hàng có tổng giá trị lớn hơn 1,000,000
SELECT *
FROM DonHang
WHERE TongGiaTri > 1000000;

-- 2. Các đơn hàng giao đến TP. Hồ Chí Minh
SELECT *
FROM DonHang
WHERE ThanhPhoGiaoHang = 'TP. Hồ Chí Minh';

-- 3. Liệt kê tất cả đơn hàng, sắp xếp theo giá trị giảm dần
SELECT *
FROM DonHang
ORDER BY TongGiaTri DESC;

-- 4. Danh sách thành phố duy nhất có đơn hàng
SELECT DISTINCT ThanhPhoGiaoHang
FROM DonHang;
