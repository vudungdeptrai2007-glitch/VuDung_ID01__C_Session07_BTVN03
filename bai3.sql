-- NOT EXISTS hoạt động theo cơ chế kiểm tra từng dòng (row-by-row)
-- Với mỗi student, database sẽ đi tìm trong Payments xem có bản ghi phù hợp không
-- Cơ chế "short-circuit":
-- Chỉ cần tìm thấy 1 dòng thỏa điều kiện → dừng ngay lập tức → không quét tiếp
-- Điều này giúp giảm rất nhiều số lần đọc dữ liệu (I/O)
-- Trong hệ thống lớn (hàng triệu user):
-- Việc dừng sớm giúp tiết kiệm CPU, RAM và thời gian truy vấn
-- Ngược lại, NOT IN:
-- Thường phải lấy toàn bộ danh sách từ subquery trước
-- Sau đó mới so sánh → dễ gây full scan, tốn tài nguyên
-- Ngoài ra, NOT IN có vấn đề với NULL:
-- Nếu subquery chứa NULL → toàn bộ kết quả có thể sai (trả về rỗng)
-- NOT EXISTS thì không bị ảnh hưởng bởi NULL
-- Và tận dụng tốt index (student_id, payment_date)
-- Kết luận:
-- NOT EXISTS tối ưu hơn về hiệu năng, ổn định hơn về logic
-- Đặc biệt phù hợp với hệ thống lớn → đây là lựa chọn của Tech Lead

SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.student_id = s.student_id
      AND YEAR(p.payment_date) = 2024
);