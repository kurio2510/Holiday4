USE holi;
-- 1. Sinh viên trẻ hơn sinh viên có mã "SV001"
SELECT *
FROM students
WHERE date_of_birth > (
SELECT date_of_birth
FROM students
WHERE id = 1
);

-- 2. Thủ khoa môn "Tiếng Anh Giao Tiếp" (lấy tất cả nếu đồng hạng)
SELECT s.full_name,s.id AS student_id,e.score
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
AND e.score = (
SELECT MAX(e2.score)
FROM enrollments e2
JOIN courses c2 ON e2.course_id = c2.id
WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
);

-- 3. Sinh viên chưa đăng ký khóa học nào
SELECT *
FROM students s
WHERE NOT EXISTS (
SELECT 1
FROM enrollments e
WHERE e.student_id = s.id
);

-- 4. Xóa khóa học "Triết học"
-- Bước 1: Xóa đăng ký liên quan
DELETE FROM enrollments
WHERE course_id IN (
    SELECT id FROM courses WHERE course_name = 'Triết học'
);

-- Bước 2: Xóa khóa học
DELETE FROM courses
WHERE course_name = 'Triết học';
