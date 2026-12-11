-- Student Management System
-- MySQL 8.0+
-- WARNING: This script drops and recreates the project database.
DROP DATABASE IF EXISTS student_management_db;
CREATE DATABASE student_management_db;
USE student_management_db;

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(20),
    date_of_birth DATE,
    department VARCHAR(80) NOT NULL,
    admission_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(15) NOT NULL UNIQUE,
    course_name VARCHAR(100) NOT NULL,
    credits TINYINT NOT NULL,
    CONSTRAINT chk_course_credits CHECK (credits BETWEEN 1 AND 6)
);

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    grade CHAR(2),
    CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id)
        REFERENCES students(student_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_enrollment_course FOREIGN KEY (course_id)
        REFERENCES courses(course_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT uq_student_course UNIQUE (student_id, course_id),
    CONSTRAINT chk_grade CHECK (grade IS NULL OR grade IN
        ('A+', 'A', 'B+', 'B', 'C', 'D', 'F'))
);

-- Sample students
INSERT INTO students (full_name, email, phone, date_of_birth, department, admission_date) VALUES
('Aarav Sharma', 'aarav.sharma@example.com', '9876501001', '2004-03-15', 'Computer Science', '2023-08-01'),
('Diya Reddy', 'diya.reddy@example.com', '9876501002', '2005-07-22', 'Information Technology', '2023-08-01'),
('Arjun Kumar', 'arjun.kumar@example.com', '9876501003', '2004-11-09', 'Computer Science', '2022-08-01'),
('Meera Patel', 'meera.patel@example.com', '9876501004', '2005-01-30', 'Electronics', '2023-08-01'),
('Ishaan Verma', 'ishaan.verma@example.com', '9876501005', '2004-06-18', 'Mechanical', '2022-08-01'),
('Ananya Rao', 'ananya.rao@example.com', '9876501006', '2005-09-12', 'Computer Science', '2024-08-01');

-- Sample courses
INSERT INTO courses (course_code, course_name, credits) VALUES
('CS101', 'Introduction to Programming', 4),
('CS102', 'Database Management Systems', 4),
('CS103', 'Data Structures', 3),
('IT201', 'Web Development', 3),
('EC101', 'Digital Electronics', 4);

-- Sample enrollments
INSERT INTO enrollments (student_id, course_id, enrollment_date, grade) VALUES
(1, 1, '2023-08-05', 'A'),
(1, 2, '2023-08-05', 'A+'),
(1, 3, '2023-08-05', 'B+'),
(2, 1, '2023-08-06', 'B'),
(2, 4, '2023-08-06', 'A'),
(3, 1, '2022-08-05', 'A+'),
(3, 2, '2022-08-05', 'B+'),
(4, 5, '2023-08-07', 'A'),
(5, 3, '2022-08-07', 'B'),
(6, 1, '2024-08-05', NULL),
(6, 4, '2024-08-05', NULL);

-- A reusable view showing student course details
CREATE VIEW student_course_details AS
SELECT
    s.student_id,
    s.full_name,
    s.department,
    c.course_code,
    c.course_name,
    e.enrollment_date,
    e.grade
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Quick verification
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;
SELECT * FROM student_course_details;
