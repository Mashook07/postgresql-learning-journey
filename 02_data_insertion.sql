-- ==========================================
-- Stage 2: Inserting and Selecting Data (DML)
-- ==========================================
-- In this stage, we learn how to add records (rows) to our 
-- table and query them.

-- 1. Insert multiple full rows into the 'students' table
-- We specify values in the exact order of columns: (student_id, name, age, grade)
INSERT INTO students 
VALUES 
    (1, 'virat', 21, 'A'),
    (2, 'ronaldo', 20, 'B');

-- 2. Insert a row with specific columns
-- If we only provide values for 'name' and 'age', the other fields 
-- (student_id and grade) will default to NULL.
INSERT INTO students (name, age)
VALUES 
    ('max', 21);

-- 3. Query the table to verify the inserted data
-- The asterisk (*) retrieves all columns from the table.
SELECT * FROM students;
