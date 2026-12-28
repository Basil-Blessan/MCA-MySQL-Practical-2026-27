-- Day 15: NULL Conditions

USE college_db;

-- 1. Make city NULL for student 110

UPDATE Students
SET City = NULL
WHERE StudentID = 110;

-- 2. Make score NULL for registration 1010

UPDATE Registrations
SET Score = NULL
WHERE RegistrationID = 1010;

-- 3. Display students whose city is NULL

SELECT * FROM Students
WHERE City IS NULL;

-- 4. Display students whose city is NOT NULL

SELECT * FROM Students
WHERE City IS NOT NULL;

-- 5. Display registrations whose score is NULL

SELECT * FROM Registrations
WHERE Score IS NULL;

-- 6. Display registrations whose score is NOT NULL

SELECT * FROM Registrations
WHERE Score IS NOT NULL;

-- 7. Display students whose CGPA is NULL

SELECT * FROM Students
WHERE CGPA IS NULL;