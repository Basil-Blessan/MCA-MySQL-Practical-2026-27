-- CO2: College Training and Placement Management System
-- Day 06: Transaction Management - ROLLBACK
-- Objective: Undo incorrect changes using ROLLBACK.

USE college_db;

-- 1. Display current fee of programme 102

SELECT * FROM TrainingPrograms
WHERE ProgramID = 102;

-- 2. Start transaction

START TRANSACTION;

-- 3. Update fee with an incorrect amount

UPDATE TrainingPrograms
SET Fee = 15000
WHERE ProgramID = 102;

-- 4. Verify modified fee

SELECT * FROM TrainingPrograms
WHERE ProgramID = 102;

-- 5. Undo the update

ROLLBACK;

-- 6. Verify original fee is restored

SELECT * FROM TrainingPrograms
WHERE ProgramID = 102;

-- 7. Perform another correct update

START TRANSACTION;

UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 102;

-- 8. Permanently save the update

COMMIT;

-- 9. Verify committed fee

SELECT * FROM TrainingPrograms
WHERE ProgramID = 102;