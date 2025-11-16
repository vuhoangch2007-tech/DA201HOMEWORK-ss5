-- Cập nhật giá bán của sách mã SKD04
UPDATE Sach
SET GiaBan = 180000
WHERE MaSach = 'SKD04';

-- Cập nhật tên tác giả của sách mã SVK02
UPDATE Sach
SET TacGia = 'Paulo Coelho'
WHERE MaSach = 'SVK02';

-- Xóa sách mã SGK01 khỏi hệ thống
DELETE FROM Sach
WHERE MaSach = 'SGK01';

-- Hiển thị toàn bộ danh sách sản phẩm còn lại
SELECT * FROM Sach;
