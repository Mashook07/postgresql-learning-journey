-- ==========================================
-- Stage 3: Updating and Deleting Records (DML)
-- ==========================================
-- In this stage, we learn how to modify existing data using UPDATE 
-- and remove records using DELETE, with conditional clauses (WHERE).

-- 1. Update data inside the 'students' table
-- We assign grade 'A' to the student named 'max'
UPDATE students
SET grade = 'A'
WHERE name = 'max';

-- Check updates
SELECT * FROM students;

-- 2. Delete data from the table
-- Delete a student whose name is 'max' and grade is NULL.
-- Note: Since we updated 'max''s grade to 'A' above, this query won't 
-- delete 'max'. This demonstrates how conditional logic filters actions.
DELETE FROM students 
WHERE name = 'max' 
  AND grade IS NULL;

-- 3. Verify final state of the students table
SELECT * FROM students;
