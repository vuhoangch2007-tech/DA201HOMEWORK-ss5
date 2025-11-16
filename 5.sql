-- 1. Khách hàng VIP: TongChiTieu > 10,000,000 và SoDonHang >= 10, sắp xếp giảm dần
SELECT *
FROM KhachHangThanThiet
WHERE TongChiTieu > 10000000
  AND SoDonHang >= 10
ORDER BY TongChiTieu DESC;

-- 2. Khách hàng mới tiềm năng ở Hà Nội: SoDonHang < 5 và TongChiTieu > 2,000,000
SELECT *
FROM KhachHangThanThiet
WHERE ThanhPho = 'Hà Nội'
  AND SoDonHang < 5
  AND TongChiTieu > 2000000;

-- 3. Khách hàng cần "hâm nóng": LanCuoiMuaHang trước ngày 2023-09-01
SELECT *
FROM KhachHangThanThiet
WHERE LanCuoiMuaHang < '2023-09-01';

-- 4. Cập nhật trạng thái khách hàng cũ (giả định tái sử dụng cột ThanhPho)
UPDATE KhachHangThanThiet
SET ThanhPho = 'Khách hàng cũ'
WHERE LanCuoiMuaHang < '2023-09-01';
