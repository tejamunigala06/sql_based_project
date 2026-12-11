# Student Management System (MySQL)

A beginner-friendly SQL project to manage students, courses, and course enrollments using MySQL 8.0.

## Technologies
- MySQL 8.0
- MySQL Workbench
- SQL

## Project structure
- `student_management.sql` — creates the database, tables, relationships, sample data, and a useful view.
- `queries.sql` — practical SELECT, filtering, JOIN, aggregate, UPDATE, and DELETE examples.
- `README.md` — setup instructions and project documentation.

## Database design
1. **students**: student details such as name, email, date of birth, department, and admission date.
2. **courses**: course name, course code, and credits.
3. **enrollments**: connects students to courses and stores enrollment date and grade.

Relationships:
- One student can have many enrollments.
- One course can have many enrollments.
- The enrollments table links students and courses (many-to-many).

## Setup in MySQL Workbench
1. Install MySQL Server 8.0 and MySQL Workbench.
2. Open MySQL Workbench and connect to your local MySQL server.
3. Open `student_management.sql`.
4. Execute the complete script using the lightning button.
5. Open `queries.sql` and run the examples individually or together.
6. Refresh the Schemas panel and select the `student_management_db` database.

## Example queries
```sql
USE student_management_db;

-- View all students
SELECT * FROM students;

-- List students with their courses
SELECT s.full_name, c.course_name, e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;
```

## Concepts demonstrated
- CREATE DATABASE and CREATE TABLE
- Primary keys and foreign keys
- NOT NULL, UNIQUE, CHECK, and DEFAULT constraints
- INSERT, SELECT, UPDATE, and DELETE
- WHERE, ORDER BY, and LIKE
- INNER JOIN and LEFT JOIN
- COUNT, AVG, MIN, MAX, and GROUP BY
- Views

## Notes
- The scripts use sample/demo student data.
- Run the setup script first.
- The setup script drops and recreates this project's database. Do not run it against a database containing data you need to keep.
- The examples in `queries.sql` include UPDATE and DELETE statements. Read each statement before executing it.

## Author
Teja Munigala
