
-- =====================================================
-- PART E: INTEGRATED CHALLENGE
-- =====================================================

-- Q19.1: List all library tables
SHOW TABLES;


-- Q19.2: Display BOOK table structure
DESCRIBE book;

-- Display MEMBER table structure
DESCRIBE member;


-- Q19.3: Create index on book title
CREATE INDEX idx_book_title
ON book(title);


-- Q19.4: Add publisher column
ALTER TABLE book
ADD COLUMN publisher VARCHAR(80);


-- Q19.5: Rename publisher to publisher_name
ALTER TABLE book
RENAME COLUMN publisher TO publisher_name;


-- Q19.6: Display final BOOK table structure
DESCRIBE book;

-- Verify index
SHOW INDEX FROM book;


-- Q20: Safely reset BOOK table records
-- TRUNCATE removes all records but keeps table structure.
-- It also resets AUTO_INCREMENT to 1.

TRUNCATE TABLE book;

-- Confirm that the table contains zero records
SELECT COUNT(*) FROM book;

-- Verify BOOK table structure remains
DESCRIBE book;


-- Q21: DROP TABLE versus ALTER TABLE
-- ALTER TABLE is generally better because:
-- 1. It preserves existing records.
-- 2. It preserves the table instead of deleting and
--    recreating the entire structure.
--
-- DROP TABLE and recreate may be acceptable when
-- a temporary practice table has no important data
-- and a complete reset is intended.
