# DBMS CO2 – SQL Lab

## Introduction

This repository contains the SQL practical activities completed for CO2 using MySQL Workbench. The project is based on a College Training and Placement Management System, which manages student details, training programmes, student registrations and scholarship eligibility. It covers database table creation, DML commands (INSERT, UPDATE and DELETE), subqueries, transaction management (COMMIT and ROLLBACK), basic SELECT statements, arithmetic operators, DISTINCT, comparison operators, BETWEEN, IN, ALL, LIKE, NULL conditions and logical operators (AND, OR and NOT). The final activity combines these concepts to prepare a placement officer's report. Each day's SQL queries were executed and verified using SELECT statements, and screenshots of the outputs are maintained as practical evidence.

## Day-wise Activities

| Day    | Activity            | Description                                                           |
| ------ | ------------------- | --------------------------------------------------------------------- |
| Day 00 | Table Creation      | Created database and four tables with primary and foreign keys.       |
| Day 01 | INSERT              | Inserted student, training programme and registration records.        |
| Day 02 | UPDATE              | Updated student details, programme fees and registration information. |
| Day 03 | DELETE              | Deleted registrations and tested referential integrity.               |
| Day 04 | INSERT Subquery     | Inserted scholarship-eligible students using a subquery.              |
| Day 05 | COMMIT              | Permanently saved changes using COMMIT.                               |
| Day 06 | ROLLBACK            | Reversed uncommitted changes using ROLLBACK.                          |
| Day 07 | Simple SELECT       | Retrieved all records and selected columns from tables.               |
| Day 08 | Arithmetic          | Performed calculations using SQL arithmetic operators.                |
| Day 09 | DISTINCT            | Retrieved unique departments, cities and other values.                |
| Day 10 | Comparison          | Used comparison operators to filter records.                          |
| Day 11 | BETWEEN             | Retrieved records within specified ranges.                            |
| Day 12 | IN                  | Retrieved records matching multiple specified values.                 |
| Day 13 | ALL                 | Compared values using ALL and subqueries.                             |
| Day 14 | LIKE                | Searched names and programmes using patterns.                         |
| Day 15 | NULL                | Retrieved records with NULL and NOT NULL values.                      |
| Day 16 | AND                 | Retrieved records satisfying multiple conditions.                     |
| Day 17 | OR                  | Retrieved records satisfying at least one condition.                  |
| Day 18 | NOT                 | Excluded records using NOT conditions.                                |
| Day 19 | Combined Queries    | Combined AND, OR and NOT operators.                                   |
| Day 20 | Placement Challenge | Prepared an integrated placement officer's report.                    |

## screenshots – Query Verification

screenshots are arranged according to the task numbers in the CO2 lab manual. Each screenshot shows the execution or verification output from MySQL Workbench.

### Screenshot Folder Structure

### Screenshot Links of verification

#### Day 00 – Table Creation

- [Task 0.1 – Database and Table Creation](screenshots/task0.1.png)
- [Task 0.2 – Table Structure Verification](screenshots/task0.2.png)

#### Day 01 – INSERT

- [Task 1.1 – Student Records](screenshots/task1.1.png)
- [Task 1.2 – Training Programme Records](screenshots/task1.2.png)
- [Task 1.3 – Registration Records](screenshots/task1.3.png)

#### Day 02 – UPDATE

- [Task 2.1 – Update Student City](screenshots/task2.1.png)
- [Task 2.2 – Update Student CGPA](screenshots/task2.2.png)
- [Task 2.3 – Increase Programme Fee](screenshots/task2.3.png)
- [Task 2.4 – Update Registration Status](screenshots/task2.4.png)
- [Task 2.5 – Update Registration Scores](screenshots/task2.5.png)
- [Task 2.6 – Update Programme Registrations](screenshots/task2.6.png)

#### Day 03 – DELETE

- [Task 3.1 – Delete Registration](screenshots/task3.1.png)
- [Task 3.2 – Delete Cancelled Registrations](screenshots/task3.2.png)
- [Task 3.3 – Delete Programme Registrations](screenshots/task3.3.png)
- [Task 3.4 – Verify Remaining Registrations](screenshots/task3.4.png)
- [Task 3.5 – Foreign Key Constraint Verification](screenshots/task3.5.png)

#### Day 04 – INSERT Using Subquery

- [Task 4.1 – Insert Eligible Students](screenshots/task4.1.png)
- [Task 4.2 – Display Scholarship Students](screenshots/task4.2.png)
- [Task 4.3 – Update Student CGPA](screenshots/task4.3.png)
- [Task 4.4 – Insert Newly Eligible Students](screenshots/task4.4.png)
- [Task 4.5 – Verify Scholarship Records](screenshots/task4.5.png)

#### Day 05 – COMMIT

- [Task 5.1 – Display Existing Fee](screenshots/task5.1.png)
- [Task 5.2 – Update Programme Fee](screenshots/task5.2.png)
- [Task 5.3 – Verify Committed Changes](screenshots/task5.3.png)

#### Day 06 – ROLLBACK

- [Task 6.1 – Display Current Fee](screenshots/task6.1.png)
- [Task 6.2 – Incorrect Fee Update](screenshots/task6.2.png)
- [Task 6.3 – Verify ROLLBACK](screenshots/task6.3.png)
- [Task 6.4 – Verify COMMIT](screenshots/task6.4.png)

#### Day 07 – Simple SELECT

- [Task 7.1 – Display All Students](screenshots/task7.1.png)
- [Task 7.2 – Display Training Programmes](screenshots/task7.2.png)
- [Task 7.3 – Display Registrations](screenshots/task7.3.png)
- [Task 7.4 – Select Student Details](screenshots/task7.4.png)
- [Task 7.5 – Select Programme Details](screenshots/task7.5.png)
- [Task 7.6 – Select Registration Details](screenshots/task7.6.png)
- [Task 7.7 – Column Aliases](screenshots/task7.7.png)

#### Day 08 – Arithmetic

- [Task 8.1 – Administrative Charge](screenshots/task8.1.png)
- [Task 8.2 – Fee Increase](screenshots/task8.2.png)
- [Task 8.3 – Fee Discount](screenshots/task8.3.png)
- [Task 8.4 – CGPA Calculation](screenshots/task8.4.png)
- [Task 8.5 – CGPA Difference](screenshots/task8.5.png)
- [Task 8.6 – Bonus Marks](screenshots/task8.6.png)
- [Task 8.7 – Remaining Fee](screenshots/task8.7.png)

#### Day 09 – DISTINCT

- [Task 9.1 – Unique Departments](screenshots/task9.1.png)
- [Task 9.2 – Unique Cities](screenshots/task9.2.png)
- [Task 9.3 – Unique Registration Status](screenshots/task9.3.png)
- [Task 9.4 – Unique Semesters](screenshots/task9.4.png)
- [Task 9.5 – Department and City Combinations](screenshots/task9.5.png)
- [Task 9.6 – Registered Programmes](screenshots/task9.6.png)

#### Day 10 – Comparison Operators

- [Task 10.1 – CGPA Greater Than 8.0](screenshots/task10.1.png)
- [Task 10.2 – CGPA Less Than 6.0](screenshots/task10.2.png)
- [Task 10.3 – CGPA Equal to 8.5](screenshots/task10.3.png)
- [Task 10.4 – CGPA Not Equal to 7.0](screenshots/task10.4.png)
- [Task 10.5 – CGPA Greater Than or Equal to 7.0](screenshots/task10.5.png)
- [Task 10.6 – CGPA Less Than or Equal to 6.5](screenshots/task10.6.png)
- [Task 10.7 – Programme Fee Greater Than 5000](screenshots/task10.7.png)
- [Task 10.8 – Registration Score Less Than 50](screenshots/task10.8.png)

#### Day 11 – BETWEEN

- [Task 11.1 – CGPA Between 7.0 and 8.5](screenshots/task11.1.png)
- [Task 11.2 – CGPA Between 6.0 and 7.5](screenshots/task11.2.png)
- [Task 11.3 – Programme Fee Range](screenshots/task11.3.png)
- [Task 11.4 – Registration Score Range](screenshots/task11.4.png)
- [Task 11.5 – Semester Range](screenshots/task11.5.png)

#### Day 12 – IN

- [Task 12.1 – Department Selection](screenshots/task12.1.png)
- [Task 12.2 – City Selection](screenshots/task12.2.png)
- [Task 12.3 – Registration Status Selection](screenshots/task12.3.png)
- [Task 12.4 – Trainer Selection](screenshots/task12.4.png)
- [Task 12.5 – Semester Selection](screenshots/task12.5.png)

#### Day 13 – ALL

- [Task 13.1 – CGPA Comparison Using ALL](screenshots/task13.1.png)
- [Task 13.2 – Registration Score Comparison](screenshots/task13.2.png)
- [Task 13.3 – Programme Fee Comparison](screenshots/task13.3.png)

#### Day 14 – LIKE

- [Task 14.1 – Names Starting with A](screenshots/task14.1.png)
- [Task 14.2 – Names Ending with a](screenshots/task14.2.png)
- [Task 14.3 – Names Containing an](screenshots/task14.3.png)
- [Task 14.4 – Second Character Search](screenshots/task14.4.png)
- [Task 14.5 – Programme Name Search](screenshots/task14.5.png)
- [Task 14.6 – Five Character Names](screenshots/task14.6.png)

#### Day 15 – NULL Conditions

- [Task 15.1 – Students with NULL City](screenshots/task15.1.png)
- [Task 15.2 – Students with NOT NULL City](screenshots/task15.2.png)
- [Task 15.3 – Registrations with NULL Score](screenshots/task15.3.png)
- [Task 15.4 – Registrations with NOT NULL Score](screenshots/task15.4.png)
- [Task 15.5 – Students with NULL CGPA](screenshots/task15.5.png)

#### Day 16 – AND

- [Task 16.1 – MCA Students with CGPA Above 7.5](screenshots/task16.1.png)
- [Task 16.2 – CGPA and Semester Condition](screenshots/task16.2.png)
- [Task 16.3 – Kottayam Students with CGPA Above 7.0](screenshots/task16.3.png)
- [Task 16.4 – Completed Registrations with High Scores](screenshots/task16.4.png)

#### Day 17 – OR

- [Task 17.1 – MCA or MBA Students](screenshots/task17.1.png)
- [Task 17.2 – Kottayam or Idukki Students](screenshots/task17.2.png)
- [Task 17.3 – CGPA or Semester Condition](screenshots/task17.3.png)
- [Task 17.4 – Registered or Completed Registrations](screenshots/task17.4.png)

#### Day 18 – NOT

- [Task 18.1 – Students Excluding MCA](screenshots/task18.1.png)
- [Task 18.2 – Registrations Excluding Cancelled](screenshots/task18.2.png)
- [Task 18.3 – CGPA Outside Range](screenshots/task18.3.png)
- [Task 18.4 – Students Excluding Selected Cities](screenshots/task18.4.png)
- [Task 18.5 – Programme Fees Outside Range](screenshots/task18.5.png)

#### Day 19 – Combined Queries

- [Task 19.1 – MCA Semester Shortlist](screenshots/task19.1.png)
- [Task 19.2 – MCA or MBA CGPA Shortlist](screenshots/task19.2.png)
- [Task 19.3 – Combined Registration Conditions](screenshots/task19.3.png)
- [Task 19.4 – City and CGPA Conditions](screenshots/task19.4.png)
- [Task 19.5 – CGPA and Department Shortlist](screenshots/task19.5.png)

#### Day 20 – Placement Challenge

- [Task 20.1 – MCA and MBA Students](screenshots/task20.1.png)
- [Task 20.2 – Students Above CGPA 8.0](screenshots/task20.2.png)
- [Task 20.3 – CGPA Comparison with BCA](screenshots/task20.3.png)
- [Task 20.4 – City-wise Student Selection](screenshots/task20.4.png)
- [Task 20.5 – Name and CGPA Conditions](screenshots/task20.5.png)
- [Task 20.6 – CGPA Range and City Exclusion](screenshots/task20.6.png)
- [Task 20.7 – Completed Training with High Scores](screenshots/task20.7.png)
- [Task 20.8 – Registrations Without Scores](screenshots/task20.8.png)
- [Task 20.9 – Discounted Training Fees](screenshots/task20.9.png)
- [Task 20.10 – Scholarship Students](screenshots/task20.10.png)
- [Task 20.11 – Updated Registration Status](screenshots/task20.11.png)
- [Task 20.12 – Deleted Cancelled Registrations](screenshots/task20.12.png)
- [Task 20.13 – COMMIT Verification](screenshots/task20.13.png)
- [Task 20.14 – ROLLBACK Verification](screenshots/task20.14.png)
