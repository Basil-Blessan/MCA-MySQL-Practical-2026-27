-- Day 11: BETWEEN Operator

USE college_db;

-- 1. Students with CGPA between 7.0 and 8.5

SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 8.5;

-- 2. Students with CGPA between 6.0 and 7.5

SELECT * FROM Students
WHERE CGPA BETWEEN 6.0 AND 7.5;

-- 3. Programmes with fees between 3000 and 8000

SELECT * FROM TrainingPrograms
WHERE Fee BETWEEN 3000 AND 8000;

-- 4. Registrations with scores between 60 and 80

SELECT * FROM Registrations
WHERE Score BETWEEN 60 AND 80;

-- 5. Students belonging to semesters 2 to 4

SELECT * FROM Students
WHERE Semester BETWEEN 2 AND 4;