-- Day 12: IN Operator

USE college_db;

-- 1. Students belonging to MCA, MBA or BCA

SELECT * FROM Students
WHERE Department IN ('MCA', 'MBA', 'BCA');

-- 2. Students from Kottayam, Idukki or Ernakulam

SELECT * FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');

-- 3. Registrations with Registered or Completed status

SELECT * FROM Registrations
WHERE Status IN ('Registered', 'Completed');

-- 4. Programmes conducted by specified trainers

SELECT * FROM TrainingPrograms
WHERE Trainer IN ('John Mathew', 'Anu Joseph');

-- 5. Students belonging to semesters 2, 3 or 4

SELECT * FROM Students
WHERE Semester IN (2, 3, 4);