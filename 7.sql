-- Nhiệm vụ 1
SELECT customer_id, amount, payment_date
FROM sakila.payment
WHERE payment_date > '2005-08-01'
  AND amount > 9.00
ORDER BY amount DESC;

-- Nhiệm vụ 2
SELECT payment_id, customer_id, staff_id, amount
FROM sakila.payment
WHERE amount = 0.00
   OR (staff_id = 1 AND amount > 10.00)
ORDER BY customer_id ASC;

/*
Nhiệm vụ 3 – Phân tích và Nhận định

1. Khách hàng VIP:
Các giao dịch có giá trị cao thường thuộc về nhóm khách hàng chi tiêu mạnh. 
Việc sắp xếp amount theo thứ tự giảm dần giúp dễ dàng nhận ra những khách hàng trả tiền nhiều nhất, 
từ đó cửa hàng có thể tập trung vào các chương trình ưu đãi phù hợp để giữ chân nhóm này.

2. Giao dịch Bất thường:
Những giao dịch amount = 0.00 có thể xuất phát từ khuyến mãi, giảm giá 100%, 
hoặc lỗi trong quá trình ghi nhận giao dịch. Đây là điểm mà quản lý cần kiểm tra 
vì có thể ảnh hưởng đến doanh thu hoặc phản ánh sai lệch về hoạt động kinh doanh.

3. Hiệu suất Nhân viên:
Việc nhân viên có staff_id = 1 xử lý các giao dịch giá trị cao có thể là dấu hiệu tốt, 
cho thấy họ được giao hoặc thu hút nhiều giao dịch quan trọng. 
Tuy nhiên để kết luận chính xác, cần thêm thông tin như tổng số giao dịch, 
tỷ lệ lỗi, tốc độ xử lý và phản hồi từ khách hàng.
*/
