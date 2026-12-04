/*
--------------------------------------------------
File              : 05_constraint_testing.sql
Purpose           : Test table constraints
Database          : college_db
--------------------------------------------------

Constraints tested:
1. PRIMARY KEY
2. AUTO_INCREMENT
3. NOT NULL
4. UNIQUE
5. CHECK
6. DEFAULT
7. FOREIGN KEY
--------------------------------------------------
*/

USE college_db;

-- Insert valid departments
INSERT INTO department (department_name, building)
VALUES
('Computer Science', 'Main Block'),
('Commerce', 'Science Block');

-- Display departments
SELECT * FROM department;

-- Insert a valid student
INSERT INTO student
(student_name, email, age, admission_date, status, department_id)
VALUES
('Amrutha', 'amrutha@example.com', 20, '2026-06-01', 'Active', 1);

-- Display students
SELECT * FROM student;

-- Insert a valid course
INSERT INTO course
(course_name, credits, department_id)
VALUES
('Database Management Systems', 3, 1);

-- Display courses
SELECT * FROM course;

-- Test DEFAULT constraint
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Anu', 'anu@example.com', 21, '2026-06-02', 1);

-- Check that status automatically becomes Active
SELECT student_id, student_name, status
FROM student;

-- Test UNIQUE constraint
-- This should produce an error because the email already exists.
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Test Student', 'amrutha@example.com', 20, '2026-06-03', 1);

-- Test CHECK constraint
-- This should produce an error because age must be 18 or above.
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Young Student', 'young@example.com', 17, '2026-06-04', 1);

-- Test FOREIGN KEY constraint
-- This should produce an error if department_id 999 does not exist.
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Foreign Key Test', 'foreign@example.com', 20, '2026-06-05', 999);