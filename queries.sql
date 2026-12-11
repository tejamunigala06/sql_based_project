-- Practical SQL Queries
-- Run the setup script student_management.sql first.
USE student_management_db;

-- 1. Display all students
SELECT * FROM students;

-- 2. Display selected student details
SELECT student_id, full_name, department FROM students;

-- 3. Find students in Computer Science
SELECT * FROM students
WHERE department = 'Computer Science';

-- 4. Search names beginning with A
SELECT * FROM students
WHERE full_name LIKE 'A%';

-- 5. Sort students alphabetically
SELECT * FROM students
ORDER BY full_name ASC;

-- 6. Count total students
SELECT COUNT(*) AS total_students
FROM students;

-- 7. Count students department-wise
SELECT department, COUNT(*) AS student_count
FROM students
GROUP BY department
ORDER BY student_count DESC;

-- 8. Show each student's enrolled courses (INNER JOIN)
SELECT s.full_name, c.course_name, e.grade
FROM enrollments e
INNER JOIN students s ON e.student_id = s.student_id
INNER JOIN courses c ON e.course_id = c.course_id
ORDER BY s.full_name, c.course_name;

-- 9. Show all students, including students with no enrollment (LEFT JOIN)
SELECT s.full_name, c.course_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
LEFT JOIN courses c ON e.course_id = c.course_id;

-- 10. Count students enrolled in each course
SELECT c.course_name, COUNT(e.student_id) AS enrolled_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY enrolled_students DESC;

-- 11. Find students who have not enrolled in any course
SELECT s.student_id, s.full_name
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- 12. Find average course credits
SELECT AVG(credits) AS average_credits
FROM courses;

-- 13. Find the highest and lowest course credits
SELECT MAX(credits) AS highest_credits,
       MIN(credits) AS lowest_credits
FROM courses;

-- 14. Display the reusable view
SELECT * FROM student_course_details;

-- 15. Update example (review the WHERE condition before running)
-- UPDATE students
-- SET phone = '9876501999'
-- WHERE student_id = 1;

-- 16. Delete example (review the WHERE condition before running)
-- Deleting a student also deletes their enrollments because of ON DELETE CASCADE.
-- DELETE FROM students
-- WHERE student_id = 6;

-- 17. Add a new student example
-- INSERT INTO students (full_name, email, phone, department)
-- VALUES ('New Student', 'new.student@example.com', '9876501990', 'Computer Science');
