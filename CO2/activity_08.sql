-- Day 08: Arithmetic Operators

USE college_db;

-- 1. Add administrative charge of 500

SELECT
ProgramName,
Fee,
Fee + 500 AS Fee_With_Charge
FROM TrainingPrograms;

-- 2. Calculate fee after 10% increase

SELECT
ProgramName,
Fee,
Fee * 1.10 AS Increased_Fee
FROM TrainingPrograms;

-- 3. Calculate fee after 15% discount

SELECT
ProgramName,
Fee,
Fee * 0.85 AS Discounted_Fee
FROM TrainingPrograms;

-- 4. Multiply CGPA by 10

SELECT
StudentName,
CGPA,
CGPA * 10 AS Percentage_Equivalent
FROM Students;

-- 5. Calculate difference between CGPA and 8.0

SELECT
StudentName,
CGPA,
CGPA - 8.0 AS CGPA_Difference
FROM Students;

-- 6. Add 5 bonus marks to registration score

SELECT
RegistrationID,
Score,
Score + 5 AS Bonus_Score
FROM Registrations;

-- 7. Deduct advance payment of 1000 from programme fee

SELECT
ProgramName,
Fee,
Fee - 1000 AS Remaining_Fee
FROM TrainingPrograms;