-- ============================================
-- SQL PRACTICE: Basics (SELECT, WHERE, AND)
-- ============================================

-- Sample Database: Students
-- This imaginary table has student information

-- CREATE TABLE students (
--     id INT PRIMARY KEY,
--     name VARCHAR(100),
--     age INT,
--     grade VARCHAR(1),
--     city VARCHAR(50),
--     gpa DECIMAL(3,2)
-- );

-- Sample Data:
-- | id | name       | age | grade | city      | gpa  |
-- |----|------------|-----|-------|-----------|------|
-- | 1  | Alice      | 20  | A     | New York  | 3.9  |
-- | 2  | Bob        | 21  | B     | Boston    | 3.5  |
-- | 3  | Charlie    | 19  | A     | New York  | 3.8  |
-- | 4  | Diana      | 20  | C     | Chicago   | 3.2  |
-- | 5  | Eve        | 22  | B     | Boston    | 3.6  |

-- ============================================
-- 1. BASIC SELECT - Get all columns and rows
-- ============================================

SELECT * FROM students;
-- Returns: All students with all information

SELECT name, age FROM students;
-- Returns: Only name and age of all students


-- ============================================
-- 2. WHERE CLAUSE - Filter by one condition
-- ============================================

SELECT * FROM students WHERE age = 20;
-- Returns: Only students who are 20 years old
-- Result: Alice, Diana

SELECT name FROM students WHERE grade = 'A';
-- Returns: Names of students with grade A
-- Result: Alice, Charlie

SELECT * FROM students WHERE city = 'Boston';
-- Returns: All students from Boston
-- Result: Bob, Eve

SELECT * FROM students WHERE gpa > 3.5;
-- Returns: Students with GPA greater than 3.5
-- Result: Alice, Charlie, Eve


-- ============================================
-- 3. AND OPERATOR - Multiple conditions
-- ============================================

SELECT * FROM students WHERE age = 20 AND grade = 'A';
-- Returns: Students who are 20 years old AND have grade A
-- Result: Alice

SELECT name FROM students WHERE city = 'Boston' AND gpa > 3.5;
-- Returns: Names of students from Boston AND GPA > 3.5
-- Result: Eve

SELECT * FROM students WHERE age = 20 AND city = 'New York';
-- Returns: Students who are 20 years old AND from New York
-- Result: Alice

SELECT name, gpa FROM students WHERE grade = 'B' AND age > 20;
-- Returns: Names and GPA of students with grade B AND age > 20
-- Result: Eve (age 22, grade B)


-- ============================================
-- 4. PRACTICE EXERCISES
-- ============================================

-- Exercise 1: Find all students from New York
-- Answer: SELECT * FROM students WHERE city = 'New York';

-- Exercise 2: Find students with grade A AND from New York
-- Answer: SELECT * FROM students WHERE grade = 'A' AND city = 'New York';

-- Exercise 3: Find students with age 21 AND grade B
-- Answer: SELECT name FROM students WHERE age = 21 AND grade = 'B';

-- Exercise 4: Find students with GPA > 3.5 AND age < 21
-- Answer: SELECT * FROM students WHERE gpa > 3.5 AND age < 21;

-- Exercise 5: Find names of students from Boston AND with GPA >= 3.6
-- Answer: SELECT name FROM students WHERE city = 'Boston' AND gpa >= 3.6;


-- ============================================
-- 5. KEY CONCEPTS TO REMEMBER
-- ============================================

-- SELECT: Chooses which columns to display
-- WHERE: Filters rows based on conditions
-- AND: Combines multiple conditions (ALL must be true)
-- Operators: =, >, <, >=, <=, !=, <>

-- Example Pattern:
-- SELECT [columns] FROM [table] WHERE [condition1] AND [condition2];
