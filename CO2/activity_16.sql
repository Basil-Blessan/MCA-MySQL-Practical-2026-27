-- Day 16: AND Operator

USE college_db;

-- 1. Students with CGPA greater than 7.5
-- and belonging to MCA

SELECT * FROM Students
WHERE CGPA > 7.5
AND Department = 'MCA';

-- 2. Students with CGPA greater than 8.0
-- and belonging to semester 2

SELECT * FROM Students
WHERE CGPA > 8.0
AND Semester = 2;

-- 3. Students from Kottayam
-- and CGPA greater than 7.0

SELECT * FROM Students
WHERE City = 'Kottayam'
AND CGPA > 7.0;

-- 4. Completed registrations with score greater than 70

SELECT * FROM Registrations
WHERE Status = 'Completed'
AND Score > 70;