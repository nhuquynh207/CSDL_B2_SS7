/*
1.Kiến trúc dữ liệu: "Derived Table" (Bảng dẫn xuất) là gì? Tại sao chuẩn SQL lại bắt buộc phải thực hiện yêu cầu gắt gao này ở mệnh đề FROM?
=>“Derived Table” (bảng dẫn xuất) là một bảng tạm thời được tạo ra từ một câu truy vấn con (subquery) đặt trong mệnh đề FROM,có thể hiểu nó như một bảng trung gian: hệ quản trị sẽ thực thi subquery trước,
 tạo ra một tập kết quả, rồi dùng tập đó như một bảng thật để truy vấn tiếp bên ngoài.
Khi bạn đặt một subquery vào FROM, SQL coi nó là một thực thể bảng độc lập trong execution plan. Mà đã là “bảng” thì bắt buộc phải có tên 
Nếu không, hệ thống không có “tên” để quản lý bảng tạm này → báo lỗi:
Every derived table must have its own alias.
*/

-- chỉnh sửa
SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;