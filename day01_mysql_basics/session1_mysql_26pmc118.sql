/*
--------------------------------------------------
Course       : MCA MySQL Practical
Session      : Session 1
Topic        : Library Database
Purpose      : Create BOOK and MEMBER tables
Author       : basil blessan
Register No  : 26pmc118
Date         : 02-12-2026
--------------------------------------------------
*/

-- Step 1: Create the database
CREATE DATABASE IF NOT EXISTS library_db;

-- Step 2: Select the database
USE library_db;


-- Step 3: Create BOOK table
CREATE TABLE book
(
    book_id INT PRIMARY KEY AUTO_INCREMENT,

    title VARCHAR(100) NOT NULL,

    isbn VARCHAR(30) UNIQUE,

    price DECIMAL(10,2) CHECK (price > 0),

    publication_year INT CHECK (publication_year >= 1900)
);


-- Step 4: Create MEMBER table
CREATE TABLE member
(
    member_id INT PRIMARY KEY AUTO_INCREMENT,

    member_name VARCHAR(100) NOT NULL,

    email VARCHAR(100) UNIQUE,

    membership_type VARCHAR(30) DEFAULT 'Regular',

    age INT CHECK (age >= 18)
);


-- Step 5: Display available tables
SHOW TABLES;


-- Step 6: Display BOOK table structure
DESCRIBE book;


-- Step 7: Display MEMBER table structure
DESCRIBE member;


-- Step 8: Display the selected database
SELECT DATABASE();