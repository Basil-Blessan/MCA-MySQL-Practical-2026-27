-- Day 20: Consolidated Placement Officer's Report

USE college_db;

-- 1. Display MCA and MBA students

SELECT * FROM Students
WHERE Department IN ('MCA', 'MBA');


-- 2. Identify students with CGPA above 8.0

SELECT * FROM Students
WHERE CGPA > 8.0;


-- 3. Students whose CGPA is higher than every BCA student

SELECT * FROM Students
WHERE CGPA > ALL
(
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);


-- 4. Students from Kottayam, Idukki and Ernakulam

SELECT * FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');


-- 5. Students whose names start with A
-- and CGPA is above 7.0

SELECT * FROM Students
WHERE StudentName LIKE 'A%'
AND CGPA > 7.0;


-- 6. Students with CGPA between 7.0 and 9.0
-- excluding students from Kottayam

SELECT * FROM Students
WHERE CGPA BETWEEN 7.0 AND 9.0
AND City <> 'Kottayam';


-- 7. Students who completed training and scored above 75

SELECT
S.StudentID,
S.StudentName,
R.ProgramID,
R.Status,
R.Score
FROM Students S
JOIN Registrations R
ON S.StudentID = R.StudentID
WHERE R.Status = 'Completed'
AND R.Score > 75;


-- 8. Students who have not received training scores

SELECT
S.StudentID,
S.StudentName,
R.RegistrationID,
R.Score
FROM Students S
JOIN Registrations R
ON S.StudentID = R.StudentID
WHERE R.Score IS NULL;


-- 9. Calculate training fee after 10% discount

SELECT
ProgramName,
Fee,
Fee * 0.90 AS Discounted_Fee
FROM TrainingPrograms;


-- 10. Insert eligible students into ScholarshipStudents

INSERT INTO ScholarshipStudents
(StudentID, StudentName, Department, CGPA)
SELECT
S.StudentID,
S.StudentName,
S.Department,
S.CGPA
FROM Students S
WHERE S.CGPA >= 8.0
AND NOT EXISTS
(
    SELECT 1
    FROM ScholarshipStudents SS
    WHERE SS.StudentID = S.StudentID
);

-- Verify scholarship records

SELECT * FROM ScholarshipStudents;


-- 11. Update selected registration status

UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 1009;

-- Verify update

SELECT * FROM Registrations
WHERE RegistrationID = 1009;

SET SQL_SAFE_UPDATES = 0;

-- 12. Delete cancelled registrations

DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- Verify deletion

SELECT * FROM Registrations
WHERE Status = 'Cancelled';


-- 13. Demonstrate COMMIT

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 103;

COMMIT;

-- Verify committed changes

SELECT * FROM TrainingPrograms
WHERE ProgramID = 103;


-- 14. Demonstrate ROLLBACK

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = 15000
WHERE ProgramID = 104;

-- Check temporary update

SELECT * FROM TrainingPrograms
WHERE ProgramID = 104;

-- Undo the update

ROLLBACK;

-- Verify original fee

SELECT * FROM TrainingPrograms
WHERE ProgramID = 104;