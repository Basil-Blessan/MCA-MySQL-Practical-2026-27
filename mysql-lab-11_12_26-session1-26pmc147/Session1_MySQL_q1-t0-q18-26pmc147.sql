-- =====================================
-- EXTENDED DDL ASSIGNMENT
/* name sagar
regno 26pmc147
date 11 12 2026
*/
-- =====================================

-- =====================================================
-- PART A: CREATE INDEX
-- =====================================================

-- Q1: Create index on student_name
CREATE INDEX idx_student_name
ON student(student_name);

-- Display student indexes
SHOW INDEX FROM student;


-- Q2: Test duplicate course codes before unique index
-- This query is intentionally commented.
-- Uncomment and execute separately to test duplicate values.

-- INSERT INTO course
-- (course_name, course_code, duration, fee)
-- VALUES ('Java Programming', 'PY101', 3, 10000);

-- EXPECTED ERROR when creating a UNIQUE index
-- because PY101 already occurs twice.

-- CREATE UNIQUE INDEX idx_course_code
-- ON course(course_code);

-- Remove the duplicate course record
DELETE FROM course
WHERE course_id = 3;

-- Create unique index after removing duplicate
CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

-- Verify unique index
SHOW INDEX FROM course;


-- Q3: Create composite index
CREATE INDEX idx_dept_status
ON student(department_id, status);

-- Verify composite index
SHOW INDEX FROM student;

-- This index helps queries filtering by department_id
-- and status together.


-- Q4: Drop student_name index
DROP INDEX idx_student_name
ON student;

-- Verify index removal
SHOW INDEX FROM student;


-- Q5: Difference between PRIMARY KEY and UNIQUE index
-- PRIMARY KEY uniquely identifies records and cannot
-- contain NULL. Only one PRIMARY KEY is allowed per table.
-- UNIQUE prevents duplicate values and multiple UNIQUE
-- indexes can exist. MySQL permits multiple NULL values
-- in a UNIQUE column.
SHOW INDEX FROM student;

-- Check the PRIMARY KEY and UNIQUE indexes in course
SHOW INDEX FROM course;


-- =====================================================
-- PART B: ALTER TABLE
-- =====================================================

-- Q6: Add phone column to student
ALTER TABLE student
ADD COLUMN phone VARCHAR(15);

-- Verify new column
DESCRIBE student;


-- Q7: Modify phone column to VARCHAR(20)
-- Place it immediately after email
ALTER TABLE student
MODIFY COLUMN phone VARCHAR(20)
AFTER email;

-- Verify column order
DESCRIBE student;


-- Q8: Rename phone column to mobile_number
ALTER TABLE student
RENAME COLUMN phone TO mobile_number;

-- Verify renamed column
DESCRIBE student;


-- Q9: Add CHECK constraint for maximum age 60
ALTER TABLE student
ADD CONSTRAINT chk_age_max
CHECK (age <= 60);

-- EXPECTED ERROR - Test separately
-- Age cannot exceed 60
-- INSERT INTO student
-- (student_name, email, age, admission_date, department_id)
-- VALUES ('Test Student', 'test65@gmail.com', 65, '2026-06-05', 1);


-- Q10: Set default building value
ALTER TABLE department
ALTER COLUMN building SET DEFAULT 'Main Block';

-- Insert department without specifying building
INSERT INTO department
(department_name)
VALUES
('Mathematics');

-- Verify default building
SELECT * FROM department;


-- Q11: Drop mobile_number column
ALTER TABLE student
DROP COLUMN mobile_number;

-- Verify column removal
DESCRIBE student;


-- Q12: Rename course table to course_master
ALTER TABLE course
RENAME TO course_master;

-- Verify table rename
SHOW TABLES;

-- Rename course_master back to course
ALTER TABLE course_master
RENAME TO course;

-- Verify final table name
SHOW TABLES;



-- =====================================================
-- PART C: TRUNCATE TABLE
-- =====================================================

-- Q13: Create a copy of department table
CREATE TABLE department_copy AS
SELECT * FROM department;

-- Remove copied records before inserting test data
TRUNCATE TABLE department_copy;

-- Insert three records into department_copy
INSERT INTO department_copy
(department_id, department_name, building)
VALUES
(101, 'Physics', 'Block C'),
(102, 'Chemistry', 'Block D'),
(103, 'Biology', 'Block E');

-- Display copied table records
SELECT * FROM department_copy;

-- Truncate the table
TRUNCATE TABLE department_copy;

-- Verify that all records are removed
SELECT COUNT(*) FROM department_copy;


-- Q14: Difference between TRUNCATE and DELETE
-- TRUNCATE removes all rows and resets AUTO_INCREMENT.
-- DELETE can remove selected rows using WHERE.
-- TRUNCATE is generally faster for removing all rows.
-- DELETE is a DML statement and can be rolled back
-- within a transaction under appropriate conditions.
-- TRUNCATE is DDL and causes an implicit commit.


-- Q15: EXPECTED ERROR - Do not execute in main script
-- Department is referenced by student through FOREIGN KEY.
-- Therefore MySQL does not allow truncating department.

-- TRUNCATE TABLE department;

-- Expected error: 1701 we tried this one but got a error
-- Cannot truncate a table referenced in a foreign key constraint.

-- Safe workaround:
-- First remove dependent student records if appropriate.
-- Then truncate the department table.
-- Do not perform this destructive test on important data.


-- =====================================================
-- PART D: DROP TABLE
-- =====================================================

-- Q16: Create temporary table
CREATE TABLE temp_test
(
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

-- Insert one record
INSERT INTO temp_test
VALUES (1, 'Temporary record');

-- Display temporary table
SELECT * FROM temp_test;

-- Drop temporary table
DROP TABLE temp_test;

-- Verify table removal
SHOW TABLES;


-- Q17: Drop department_copy only if it exists
DROP TABLE IF EXISTS department_copy;

-- IF EXISTS prevents an error when the table
-- does not exist during script execution.


-- Q18: Foreign key explanation
-- DROP TABLE department;
-- Do not execute this statement.

-- The student table references department through
-- a FOREIGN KEY.
-- First remove or safely migrate dependent student records,
-- then remove the foreign key constraint from student,
-- and only then drop the department table.
