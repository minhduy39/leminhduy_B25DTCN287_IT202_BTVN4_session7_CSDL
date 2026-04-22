/*
1. Khám nghiệm tử thi:
- Bản chất vấn đề:
Trong SQL, NULL không phải là một giá trị, mà là trạng thái "chưa xác định" (unknown). Khi bạn sử dụng NOT IN (1, 2, NULL), hệ thống sẽ phân tách biểu thức này thành:
id <> 1 AND id <> 2 AND id <> NULL
- Lý do kết quả luôn rỗng :
	Bất kỳ phép so sánh nào với NULL (như <>, =, >) đều trả về kết quả là UNKNOWN.
    Trong logic AND, chỉ cần một vế là UNKNOWN, thì toàn bộ biểu thức kết quả sẽ là FALSE hoặc UNKNOWN.
    
2. Giải pháp
- Cần đảm bảo tập hợp trả về từ truy vấn con tuyệt đối không chứa NULL.
- Mệnh đề cần vá: WHERE course_id IS NOT NULL
*/

-- 3. Thực thi:
SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id IS NOT NULL
);