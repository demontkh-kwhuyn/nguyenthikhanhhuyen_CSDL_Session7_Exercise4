/*
Bản chất Boolean Logic:
Toán tử NOT IN thực chất là một chuỗi các phép so sánh AND kết hợp với <>.
Ví dụ: id NOT IN (1, 2, NULL) sẽ được phân tách thành:
id <> 1 AND id <> 2 AND id <> NULL

Trong SQL, mọi phép so sánh với NULL (như id <> NULL) đều trả về kết quả là UNKNOWN (không xác định), chứ không phải TRUE.
Theo quy tắc của phép AND: Chỉ cần một vế là UNKNOWN, kết quả cuối cùng của cả biểu thức sẽ là UNKNOWN hoặc FALSE.
Kết luận: Vì điều kiện WHERE chỉ lấy những dòng có kết quả là TRUE, nên khi gặp NULL,
 toàn bộ câu lệnh bị "sập" và không trả về bất kỳ dòng nà
*/
/*
Cách 1 (Vá Subquery): Thêm điều kiện loại trừ NULL 
ngay trong bảng Enrollments để danh sách trả về chỉ toàn các ID hợp lệ.
Cách 2 (An toàn tuyệt đối): Chuyển hẳn sang dùng NOT EXISTS. 
Đây là cách các Senior thường dùng vì nó không bị ảnh hưởng bởi giá trị NULL và hiệu năng tốt hơn.
*/
-- Lựa chọn 1: Dùng NOT EXISTS (có tham khảo AI cách này vì chưa biết cách sử dụng)
SELECT * 
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments e 
    WHERE e.course_id = c.id
);

-- Lựa chọn 2: NOT IN 
SELECT * 
FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id IS NOT NULL
);

