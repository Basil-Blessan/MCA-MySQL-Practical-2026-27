-- Day 13: ALL Operator

USE college_db;

-- 1. Students whose CGPA is greater than
-- ALL students belonging to BCA department

SELECT * FROM Students
WHERE CGPA > ALL
(
    SELECT CGPA
    FROM Students
    WHERE Department = 'BCA'
);

-- 2. Registrations whose score is greater than
-- ALL scores in programme 101

SELECT * FROM Registrations
WHERE Score > ALL
(
    SELECT Score
    FROM Registrations
    WHERE ProgramID = 101
    AND Score IS NOT NULL
);

-- 3. Programmes whose fees are greater than
-- ALL fees of programmes conducted by John Mathew

SELECT * FROM TrainingPrograms
WHERE Fee > ALL
(
    SELECT Fee
    FROM TrainingPrograms
    WHERE Trainer = 'John Mathew'
);