-- Day 10: Comparison Operators

USE college_db;

-- 1. Students whose CGPA is greater than 8.0

SELECT * FROM Students
WHERE CGPA > 8.0;

-- 2. Students whose CGPA is less than 6.0

SELECT * FROM Students
WHERE CGPA < 6.0;

-- 3. Students whose CGPA equals 8.5

SELECT * FROM Students
WHERE CGPA = 8.50;

-- 4. Students whose CGPA is not equal to 7.0

SELECT * FROM Students
WHERE CGPA <> 7.0;

-- 5. Students whose CGPA is greater than or equal to 7.0

SELECT * FROM Students
WHERE CGPA >= 7.0;

-- 6. Students whose CGPA is less than or equal to 6.5

SELECT * FROM Students
WHERE CGPA <= 6.5;

-- 7. Programmes whose fees are greater than 5000

SELECT * FROM TrainingPrograms
WHERE Fee > 5000;

-- 8. Registrations whose scores are less than 50

SELECT * FROM Registrations
WHERE Score < 50;