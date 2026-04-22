/*
	Cơ chế "Short-circuit" (Dừng sớm) của EXISTS:
	Khi bạn dùng EXISTS (hoặc NOT EXISTS), database engine chỉ cần tìm thấy một bản ghi duy nhất thỏa mãn điều kiện trong subquery là nó có thể dừng việc tìm kiếm và trả về giá trị TRUE (hoặc FALSE cho NOT EXISTS).
    Nó không cần quét hết toàn bộ bảng Payments.
    Còn not in thì ngược lại, nó phải so sánh với toàn bộ giá trị của bảng và bên cạnh đó nó còn trả về giá trị NULL khi đó NOT IN trả về giá trị rỗng => rủi ro lớn với dữ liệu
*/

SELECT email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1 
    FROM Payments p
    WHERE p.student_id = s.id 
      AND p.payment_date >= '2024-01-01' 
      AND p.payment_date <= '2024-12-31'
);