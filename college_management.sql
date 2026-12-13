CREATE DATABASE CollegeDB;

USE CollegeDB;

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT CHECK (age >= 17),
    email VARCHAR(100) UNIQUE,
    dept_id INT,
    FOREIGN KEY (dept_id)
    REFERENCES Department(dept_id)
);

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject VARCHAR(50),
    marks INT CHECK (marks BETWEEN 0 AND 100),
    FOREIGN KEY (student_id)
    REFERENCES Student(student_id)
);

INSERT INTO Department VALUES
(1, 'CSBS'),
(2, 'CSE'),
(3, 'IT'),
(4, 'ECE');

INSERT INTO Student VALUES
(101, 'Arun', 21, 'arun@gmail.com', 1),
(102, 'Priya', 20, 'priya@gmail.com', 2),
(103, 'Karthik', 22, 'karthik@gmail.com', 1),
(104, 'Divya', 21, 'divya@gmail.com', 3),
(105, 'Rahul', 20, 'rahul@gmail.com', 2);

INSERT INTO Marks VALUES
(1, 101, 'Java', 85),
(2, 101, 'SQL', 90),
(3, 102, 'Java', 78),
(4, 102, 'SQL', 88),
(5, 103, 'Java', 92),
(6, 103, 'SQL', 95),
(7, 104, 'Java', 80),
(8, 105, 'SQL', 75);

-- Display all students
SELECT * FROM Student;

-- Display specific columns
SELECT name, age FROM Student;

-- Find student using ID
SELECT * FROM Student
WHERE student_id = 101;

-- Find students above 20 years
SELECT * FROM Student
WHERE age > 20;

-- Find students from CSBS and CSE
SELECT * FROM Student
WHERE dept_id IN (1, 2);

-- Find names starting with A
SELECT * FROM Student
WHERE name LIKE 'A%';

-- Find students aged between 20 and 22
SELECT * FROM Student
WHERE age BETWEEN 20 AND 22;

-- Display unique department IDs
SELECT DISTINCT dept_id FROM Student;

-- Sort by name
SELECT * FROM Student
ORDER BY name ASC;

-- Display first three records
SELECT * FROM Student
LIMIT 3;

-- Update student age
UPDATE Student
SET age = 22
WHERE student_id = 101;

-- Update department
UPDATE Student
SET dept_id = 3
WHERE student_id = 105;

-- Delete a student
DELETE FROM Student
WHERE student_id = 104;

-- Total students
SELECT COUNT(*) FROM Student;

-- Average marks
SELECT AVG(marks) FROM Marks;

-- Highest marks
SELECT MAX(marks) FROM Marks;

-- Lowest marks
SELECT MIN(marks) FROM Marks;

-- Total marks
SELECT SUM(marks) FROM Marks;

-- Count students in each department
SELECT dept_id, COUNT(*) AS TotalStudents
FROM Student
GROUP BY dept_id;

-- Average marks in each subject
SELECT subject, AVG(marks) AS AverageMarks
FROM Marks
GROUP BY subject;

-- Departments having more than one student
SELECT dept_id, COUNT(*) AS TotalStudents
FROM Student
GROUP BY dept_id
HAVING COUNT(*) > 1;

-- INNER JOIN
SELECT S.name, D.dept_name
FROM Student S
INNER JOIN Department D
ON S.dept_id = D.dept_id;

-- LEFT JOIN
SELECT S.name, D.dept_name
FROM Student S
LEFT JOIN Department D
ON S.dept_id = D.dept_id;

-- RIGHT JOIN
SELECT S.name, D.dept_name
FROM Student S
RIGHT JOIN Department D
ON S.dept_id = D.dept_id;

-- CROSS JOIN
SELECT S.name, D.dept_name
FROM Student S
CROSS JOIN Department D;

-- SELF JOIN: Students in the same department
SELECT A.name, B.name, A.dept_id
FROM Student A
JOIN Student B
ON A.dept_id = B.dept_id
WHERE A.student_id < B.student_id;

-- Students scoring above average in Java
SELECT student_id, marks
FROM Marks
WHERE subject = 'Java'
AND marks > (
    SELECT AVG(marks)
    FROM Marks
    WHERE subject = 'Java'
);

-- Student with highest Java marks
SELECT student_id, marks
FROM Marks
WHERE subject = 'Java'
AND marks = (
    SELECT MAX(marks)
    FROM Marks
    WHERE subject = 'Java'
);

-- Students belonging to CSBS
SELECT *
FROM Student
WHERE dept_id = (
    SELECT dept_id
    FROM Department
    WHERE dept_name = 'CSBS'
);

SELECT student_id, subject, marks,
CASE
    WHEN marks >= 90 THEN 'Excellent'
    WHEN marks >= 75 THEN 'Good'
    WHEN marks >= 50 THEN 'Average'
    ELSE 'Fail'
END AS Result
FROM Marks;

-- Add a phone column
ALTER TABLE Student
ADD phone VARCHAR(15);

-- Create a view
CREATE VIEW StudentDetails AS
SELECT S.student_id, S.name, D.dept_name
FROM Student S
JOIN Department D
ON S.dept_id = D.dept_id;

-- Display view
SELECT * FROM StudentDetails;

-- Create an index
CREATE INDEX idx_student_name
ON Student(name);

-- Drop view
DROP VIEW StudentDetails;

-- Drop index (MySQL)
DROP INDEX idx_student_name ON Student;

START TRANSACTION;

UPDATE Marks
SET marks = 95
WHERE mark_id = 1;

SAVEPOINT S1;

UPDATE Marks
SET marks = 50
WHERE mark_id = 2;

ROLLBACK TO S1;

COMMIT;

-- Remove all records but retain table
-- Execute only when you no longer need the data
TRUNCATE TABLE Marks;

-- Delete an entire table
-- Execute only when you no longer need its structure
DROP TABLE Marks;