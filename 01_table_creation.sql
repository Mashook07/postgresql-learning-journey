-- ==========================================
-- Stage 1: Basic Table Creation (DDL)
-- ==========================================
-- In this stage, we learn how to define a table schema, 
-- specify columns, and assign basic data types.

-- 1. Create a table named 'students'
-- We use:
--   - INT for numerical IDs and age
--   - VARCHAR(50) for variable-length character text (up to 50 characters)
--   - VARCHAR(1) for grade letter (e.g. 'A', 'B')
CREATE TABLE students (
    student_id INT,
    name VARCHAR(50),
    age INT,
    grade VARCHAR(1)
);

-- 2. Verify table creation
-- To check if the table is created and see its structure, 
-- you can run:
-- SELECT * FROM students;
