-- Day 14: LIKE Operator

USE college_db;

-- 1. Students whose names begin with A

SELECT * FROM Students
WHERE StudentName LIKE 'A%';

-- 2. Students whose names end with a

SELECT * FROM Students
WHERE StudentName LIKE '%a';

-- 3. Students whose names contain 'an'

SELECT * FROM Students
WHERE StudentName LIKE '%an%';

-- 4. Students whose second character is a

SELECT * FROM Students
WHERE StudentName LIKE '_a%';

-- 5. Programmes whose names contain Java

SELECT * FROM TrainingPrograms
WHERE ProgramName LIKE '%Java%';

-- 6. Students whose names contain exactly five characters

SELECT * FROM Students
WHERE StudentName LIKE '_____';