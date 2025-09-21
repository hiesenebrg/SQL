-- Create a new table
CREATE TABLE staff (
  staff_id VARCHAR(30) PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  gender CHAR(1) CHECK (gender IN ('M', 'F')),
  join_date DATE,
  staff_type VARCHAR(20),
  -- Foreign key constraints
  school_id INT REFERENCES school(school_id),
  address_id INT REFERENCES address(address_id)
);

-- Insert a record into staff table
INSERT INTO staff (staff_id, first_name, last_name, gender, join_date, staff_type, school_id, address_id)
VALUES ('stf2004', 'John', 'Doe', 'M', '2022-01-15', 'Teaching', 1, 101);

-- Insert multiple records
INSERT INTO staff (staff_id, first_name, last_name, gender, join_date, staff_type, school_id, address_id)
VALUES 
('stf2005', 'Jane', 'Smith', 'F', '2021-03-10', 'Non-Teaching', 1, 102),
('stf2006', 'Alice', 'Johnson', 'F', '2020-05-20', 'Teaching', 1, 103),
('stf2007', 'Bob', 'Brown', 'M', '2019-07-25', 'Teaching', 1, 104);

-- Update salary for staff
UPDATE staff_salary
SET salary = 12000
WHERE staff_id = 'stf2004';

-- Update multiple columns
UPDATE staff
SET first_name = 'Johnny', last_name = 'Doe Jr.', gender = 'M'
WHERE staff_id = 'stf2004';

-- Delete specific records
DELETE FROM address
WHERE country = 'Malaysia';

-- Delete all records from a table
DELETE FROM address;

-- Select data from table
SELECT * FROM students;

-- Select specific columns
SELECT id, first_name FROM students;

-- Comparison operators
SELECT * FROM subjects WHERE subject_name = 'Mathematics';
SELECT * FROM subjects WHERE subject_name != 'Mathematics';

-- Using LIKE and wildcard %
SELECT * FROM subjects WHERE subject_name LIKE 'Y%';  -- starts with Y
SELECT * FROM subjects WHERE subject_name LIKE '%c';  -- ends with c

-- AND & OR operators
SELECT * FROM staff WHERE gender = 'F' AND age > 50;
SELECT * FROM staff WHERE gender = 'F' OR age > 50;

-- IN and NOT IN
SELECT * FROM subjects WHERE subject_name IN ('Mathematics', 'Science', 'Arts');
SELECT * FROM subjects WHERE subject_name NOT IN ('Mathematics', 'Science', 'Arts');

-- Using BETWEEN
SELECT * FROM staff WHERE salary BETWEEN 5000 AND 10000;

-- Using HAVING with GROUP BY
SELECT class_id, COUNT(*) AS number_of_students
FROM student_classes
GROUP BY class_id
HAVING COUNT(*) > 100;

-- Grouping parents with more than one kid
SELECT parent_id, COUNT(*) AS num_kids
FROM student_parent
GROUP BY parent_id
HAVING COUNT(*) > 1;

-- Subqueries example
-- Get parents with more than one kid
SELECT parent_id FROM student_parent
GROUP BY parent_id
HAVING COUNT(*) > 1;

-- Get detailed info of these parents and children
SELECT p.parent_name, s.first_name, s.age, s.gender, a.street, a.city
FROM (SELECT parent_id, parent_name FROM parent) p
JOIN student_parent sp ON p.parent_id = sp.parent_id
JOIN student s ON s.student_id = sp.student_id
JOIN address a ON s.address_id = a.address_id
WHERE p.parent_id IN (
    SELECT parent_id FROM student_parent
    GROUP BY parent_id
    HAVING COUNT(*) > 1
);

-- Aggregate functions
-- Average salary
SELECT AVG(salary) AS avg_salary
FROM staff_salary
WHERE staff_type = 'Non-Teaching';

-- Sum of salaries
SELECT SUM(salary) AS total_salary
FROM staff_salary;

-- Max and Min salary
SELECT MAX(salary) AS max_salary, MIN(salary) AS min_salary
FROM staff_salary;

-- Inner join example
SELECT s.first_name, s.last_name, ss.salary
FROM staff s
JOIN staff_salary ss ON s.staff_id = ss.staff_id;

-- Outer joins
-- Left outer join
SELECT s.first_name, s.last_name, ss.salary
FROM staff s
LEFT JOIN staff_salary ss ON s.staff_id = ss.staff_id;

-- Right outer join
SELECT s.first_name, s.last_name, ss.salary
FROM staff s
RIGHT JOIN staff_salary ss ON s.staff_id = ss.staff_id;

-- Full outer join
SELECT s.first_name, s.last_name, ss.salary
FROM staff s
FULL OUTER JOIN staff_salary ss ON s.staff_id = ss.staff_id;



-- Data Manipulation Language (DML)

-- Alter table to add a new column
ALTER TABLE staff
ADD email VARCHAR(100);

-- Alter table to modify an existing column
ALTER TABLE staff
ALTER COLUMN staff_type SET NOT NULL;

-- Alter table to drop a column
ALTER TABLE staff
DROP COLUMN address_id;

-- Alter table to rename a column
ALTER TABLE staff
RENAME COLUMN first_name TO fname;

-- Alter table to add a foreign key constraint
ALTER TABLE staff
ADD CONSTRAINT fk_school
FOREIGN KEY (school_id) REFERENCES school(school_id);
-- Update record
UPDATE staff
SET staff_type = 'Non-Teaching'
WHERE staff_id = 'stf2005';

-- Delete record
DELETE FROM staff
WHERE staff_id = 'stf2006';

-- Data Control Language (DCL)
GRANT SELECT, INSERT ON staff TO analyst_user;
REVOKE DELETE ON staff FROM temp_user;

-- Transaction Control Language (TCL)
BEGIN;

-- Commit the transaction
COMMIT;

-- Rollback the transaction
ROLLBACK;

-- Data Query Language (DQL)
-- Select all records from staff
SELECT * FROM staff;

-- Select specific records with a condition
SELECT * FROM staff WHERE staff_type = 'Teaching';

--DCL
GRANT SELECT ON employees TO analyst_user;
REVOKE INSERT ON employees FROM temp_user;
