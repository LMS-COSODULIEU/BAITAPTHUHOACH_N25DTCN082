-- =============================================
-- HỆ THỐNG QUẢN LÝ KHÓA HỌC TRUNG TÂM ĐÀO TẠO
-- =============================================

-- 1. TẠO CẤU TRÚC BẢNG
CREATE DATABASE IF NOT EXISTS trung_tam_dao_tao;
USE trung_tam_dao_tao;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    gender VARCHAR(10),
    age INT
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    tuition_fee DECIMAL(10, 2)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    score DECIMAL(4, 2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- 2. NHẬP DỮ LIỆU MẪU
INSERT INTO students (full_name, gender, age) VALUES 
('Nguyen Van A', 'Nam', 20), ('Tran Thi B', 'Nu', 21), ('Le Van C', 'Nam', 22), 
('Pham Thi D', 'Nu', 20), ('Hoang Van E', 'Nam', 23), ('Do Thi F', 'Nu', 21), 
('Vu Van G', 'Nam', 22), ('Dang Thi H', 'Nu', 20), ('Bui Van I', 'Nam', 24), ('Ngo Thi K', 'Nu', 22);

INSERT INTO courses (course_name, tuition_fee) VALUES 
('Java', 500), ('Python', 600), ('MySQL', 400), ('ReactJS', 700), ('Testing', 300);

INSERT INTO enrollments (student_id, course_id, enroll_date, score) VALUES 
(1,1,'2026-01-01', 8.5), (1,2,'2026-01-05', 9.0), (2,1,'2026-01-02', 7.5), (3,3,'2026-01-03', 6.0), 
(4,4,'2026-01-04', 8.0), (5,5,'2026-01-06', 7.0), (6,2,'2026-01-07', 8.5), (7,3,'2026-01-08', 9.5), 
(8,4,'2026-01-09', 5.5), (9,1,'2026-01-10', 7.0), (10,5,'2026-01-11', 8.0), (2,3,'2026-01-12', 6.5), 
(3,2,'2026-01-13', 9.0), (4,1,'2026-01-14', 7.5), (5,4,'2026-01-15', 8.5);

-- 3. CÁC CÂU TRUY VẤN
-- Câu 1
SELECT * FROM students;
-- Câu 2
SELECT full_name AS 'Ten Sinh Vien', age AS 'Tuoi' FROM students;
-- Câu 3
UPDATE students SET age = 25 WHERE student_id = 1;
-- Câu 4
DELETE FROM enrollments WHERE enrollment_id = 1;
-- Câu 5
SELECT COUNT(*) AS total_students FROM students;
-- Câu 6
SELECT MAX(score) AS Max_Score, MIN(score) AS Min_Score, AVG(score) AS Avg_Score FROM enrollments;
-- Câu 7
SELECT SUM(tuition_fee) AS Total_Tuition FROM courses;
-- Câu 8
SELECT c.course_name, COUNT(e.student_id) AS total_student FROM courses c LEFT JOIN enrollments e ON c.course_id = e.course_id GROUP BY c.course_name;
-- Câu 9
SELECT c.course_name, AVG(e.score) AS Avg_Score FROM courses c JOIN enrollments e ON c.course_id = e.course_id GROUP BY c.course_name;
-- Câu 10
SELECT c.course_name FROM courses c JOIN enrollments e ON c.course_id = e.course_id GROUP BY c.course_id HAVING COUNT(e.student_id) > 2;
-- Câu 11
SELECT * FROM students WHERE student_id IN (SELECT student_id FROM enrollments WHERE score = (SELECT MAX(score) FROM enrollments));
-- Câu 12
SELECT * FROM students WHERE student_id IN (SELECT student_id FROM enrollments WHERE score = (SELECT MIN(score) FROM enrollments));
-- Câu 13
SELECT s.full_name, e.score FROM students s JOIN enrollments e ON s.student_id = e.student_id WHERE e.score > (SELECT AVG(score) FROM enrollments);
-- Câu 14
SELECT * FROM courses WHERE tuition_fee = (SELECT MAX(tuition_fee) FROM courses);
-- Câu 15
SELECT s.full_name, c.course_name, e.score FROM enrollments e JOIN students s ON e.student_id = s.student_id JOIN courses c ON e.course_id = c.course_id;
-- Câu 16
SELECT s.full_name, c.course_name, e.enroll_date FROM enrollments e JOIN students s ON e.student_id = s.student_id JOIN courses c ON e.course_id = c.course_id;
-- Câu 17
SELECT c.course_name, COUNT(e.student_id) AS total_student FROM courses c JOIN enrollments e ON c.course_id = e.course_id GROUP BY c.course_id;
-- Câu 18
SELECT c.course_name, AVG(e.score) AS avg_score FROM courses c JOIN enrollments e ON c.course_id = e.course_id GROUP BY c.course_id;
-- Câu 19
SELECT c.course_name FROM courses c JOIN enrollments e ON c.course_id = e.course_id GROUP BY c.course_id ORDER BY COUNT(e.student_id) DESC LIMIT 1;
-- Câu 20
SELECT s.full_name FROM students s JOIN enrollments e ON s.student_id = e.student_id GROUP BY s.student_id ORDER BY COUNT(e.course_id) DESC LIMIT 1;
-- Câu 21
SELECT s.full_name, e.score, c.course_name FROM enrollments e 
JOIN students s ON e.student_id = s.student_id 
JOIN courses c ON e.course_id = c.course_id 
WHERE e.score > (SELECT AVG(e2.score) FROM enrollments e2 WHERE e2.course_id = e.course_id);