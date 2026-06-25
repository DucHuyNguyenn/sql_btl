-- ==========================================
-- HỆ THỐNG QUẢN LÝ KHÓA HỌC TRUNG TÂM ĐÀO TẠO
-- ==========================================

DROP DATABASE IF EXISTS CourseManagement;
CREATE DATABASE CourseManagement;
USE CourseManagement;

-- ===========================
-- TẠO BẢNG
-- ===========================

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    age INT
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    tuition_fee DECIMAL(10,2)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    score DECIMAL(4,2),

    FOREIGN KEY(student_id) REFERENCES students(student_id),
    FOREIGN KEY(course_id) REFERENCES courses(course_id)
);

-- ===========================
-- DỮ LIỆU STUDENTS
-- ===========================

INSERT INTO students(full_name, gender, age)
VALUES
('Nguyen Van A','Nam',20),
('Tran Thi B','Nu',21),
('Le Van C','Nam',22),
('Pham Thi D','Nu',19),
('Hoang Van E','Nam',23),
('Vo Thi F','Nu',20),
('Nguyen Van G','Nam',21),
('Tran Van H','Nam',22),
('Le Thi I','Nu',20),
('Pham Van K','Nam',24);

-- ===========================
-- DỮ LIỆU COURSES
-- ===========================

INSERT INTO courses(course_name, tuition_fee)
VALUES
('Java',3500000),
('Python',4000000),
('MySQL',3000000),
('ReactJS',4500000),
('Testing',2500000);

-- ===========================
-- DỮ LIỆU ENROLLMENTS
-- ===========================

INSERT INTO enrollments(student_id, course_id, enroll_date, score)
VALUES
(1,1,'2025-01-10',8.5),
(1,2,'2025-01-12',9.0),
(2,2,'2025-01-15',7.5),
(2,3,'2025-01-16',8.0),
(3,1,'2025-01-18',6.5),
(3,4,'2025-01-20',9.5),
(4,5,'2025-01-21',7.0),
(5,1,'2025-01-22',8.2),
(6,2,'2025-01-23',9.1),
(7,3,'2025-01-24',6.8),
(8,4,'2025-01-25',7.9),
(9,5,'2025-01-26',8.8),
(10,1,'2025-01-27',9.6),
(5,3,'2025-01-28',7.4),
(6,5,'2025-01-29',8.3);

-- ======================================
-- CÂU 1
-- ======================================

SELECT *
FROM students;

-- ======================================
-- CÂU 2
-- ======================================

SELECT
    full_name AS 'Tên sinh viên',
    age AS 'Tuổi'
FROM students;

-- ======================================
-- CÂU 3
-- ======================================

UPDATE students
SET age = 25
WHERE student_id = 1;

-- ======================================
-- CÂU 4
-- ======================================

DELETE FROM enrollments
WHERE enrollment_id = 5;

-- ======================================
-- CÂU 5
-- ======================================

SELECT COUNT(*) AS total_student
FROM students;

-- ======================================
-- CÂU 6
-- ======================================

SELECT
    MAX(score) AS highest_score,
    MIN(score) AS lowest_score,
    AVG(score) AS average_score
FROM enrollments;

-- ======================================
-- CÂU 7
-- ======================================

SELECT SUM(tuition_fee) AS total_tuition
FROM courses;

-- ======================================
-- CÂU 8
-- ======================================

SELECT
    c.course_name,
    COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- ======================================
-- CÂU 9
-- ======================================

SELECT
    c.course_name,
    AVG(e.score) AS average_score
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name;

-- ======================================
-- CÂU 10
-- ======================================

SELECT
    c.course_name,
    COUNT(*) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name
HAVING COUNT(*) > 2;

-- ======================================
-- CÂU 11
-- ======================================

SELECT
    s.full_name,
    e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score = (
    SELECT MAX(score)
    FROM enrollments
);

-- ======================================
-- CÂU 12
-- ======================================

SELECT
    s.full_name,
    e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score = (
    SELECT MIN(score)
    FROM enrollments
);

-- ======================================
-- CÂU 13
-- ======================================

SELECT
    s.full_name,
    e.score
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
WHERE e.score > (
    SELECT AVG(score)
    FROM enrollments
);

-- ======================================
-- CÂU 14
-- ======================================

SELECT *
FROM courses
WHERE tuition_fee = (
    SELECT MAX(tuition_fee)
    FROM courses
);

-- ======================================
-- CÂU 15
-- ======================================

SELECT
    s.full_name,
    c.course_name,
    e.score
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id;

-- ======================================
-- CÂU 16
-- ======================================

SELECT
    s.full_name,
    c.course_name,
    e.enroll_date
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id;

-- ======================================
-- CÂU 17
-- ======================================

SELECT
    c.course_name,
    COUNT(*) AS total_student
FROM enrollments e
JOIN courses c
ON e.course_id = c.course_id
GROUP BY c.course_name;

-- ======================================
-- CÂU 18
-- ======================================

SELECT
    c.course_name,
    AVG(e.score) AS average_score
FROM enrollments e
JOIN courses c
ON e.course_id = c.course_id
GROUP BY c.course_name;

-- ======================================
-- CÂU 19
-- ======================================

SELECT
    c.course_name,
    COUNT(*) AS total_student
FROM enrollments e
JOIN courses c
ON e.course_id = c.course_id
GROUP BY c.course_name
HAVING COUNT(*) = (
    SELECT MAX(total_student)
    FROM (
        SELECT COUNT(*) AS total_student
        FROM enrollments
        GROUP BY course_id
    ) t
);

-- ======================================
-- CÂU 20
-- ======================================

SELECT
    s.full_name,
    COUNT(*) AS total_course
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING COUNT(*) = (
    SELECT MAX(total_course)
    FROM (
        SELECT COUNT(*) AS total_course
        FROM enrollments
        GROUP BY student_id
    ) t
);

-- ======================================
-- CÂU 21
-- ======================================

SELECT
    s.full_name,
    c.course_name,
    e.score
FROM enrollments e
JOIN students s
ON e.student_id = s.student_id
JOIN courses c
ON e.course_id = c.course_id
WHERE e.score > (
    SELECT AVG(score)
    FROM enrollments
    WHERE course_id = e.course_id
);