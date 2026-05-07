-- SQL sẽ:
-- Duyệt từng dòng khóa học
-- Với mỗi dòng, lấy:
-- tên khóa học
-- giá khóa học
-- Đồng thời chèn thêm giá trị trung bình toàn bảng từ subquery
-- Tính toán chênh lệch ngay trên từng dòng

SELECT
    title,
    price,
    price - (
        SELECT AVG(price)
        FROM Course
    ) AS Price_Difference
FROM Course;