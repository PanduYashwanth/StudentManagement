CREATE DATABASE student_management;

USE student_management;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50),
    department VARCHAR(20),
    marks INT,
    email VARCHAR(100)
);
INSERT INTO students
VALUES
(1, 'Rahul', 20, 'Male', 'Bidar', 'CSE', 85, 'rahul@gmail.com'),
(2, 'Priya', 21, 'Female', 'Bangalore', 'CSE', 92, 'priya@gmail.com'),
(3, 'Amit', 22, 'Male', 'Hyderabad', 'ECE', 76, 'amit@gmail.com'),
(4, 'Sneha', 20, 'Female', 'Bidar', 'ECE', 88, 'sneha@gmail.com'),
(5, 'Kiran', 23, 'Male', 'Bangalore', 'CSE', 67, 'kiran@gmail.com'),
(6, 'Anu', 21, 'Female', 'Mumbai', 'ISE', 95, 'anu@gmail.com'),
(7, 'Arjun', 22, 'Male', 'Pune', 'ISE', 72, 'arjun@gmail.com'),
(8, 'Neha', 20, 'Female', 'Bidar', 'CSE', 81, 'neha@gmail.com'),
(9, 'Ravi', 24, 'Male', 'Mumbai', 'ECE', 69, 'ravi@gmail.com'),
(10, 'Pooja', 21, 'Female', 'Pune', 'CSE', 89, 'pooja@gmail.com');

SELECT * FROM students;
-- Display students from Bidar
SELECT * FROM students
WHERE city = 'Bidar';

-- Students scoring above 80
SELECT * FROM students
WHERE marks > 80;

-- CSE students scoring above 80
SELECT * FROM students
WHERE department = 'CSE'
AND marks > 80;

-- Students from Bidar or Mumbai
SELECT * FROM students
WHERE city = 'Bidar'
OR city = 'Mumbai';

-- Marks between 70 and 90
SELECT * FROM students
WHERE marks BETWEEN 70 AND 90;

-- Students not from Bangalore
SELECT * FROM students
WHERE city <> 'Bangalore';

-- Names starting with A
SELECT * FROM students
WHERE name LIKE 'A%';

-- Names ending with a
SELECT * FROM students
WHERE name LIKE '%a';

-- Names containing i
SELECT * FROM students
WHERE name LIKE '%i%';

-- Highest marks
SELECT MAX(marks) AS highest_marks
FROM students;

-- Lowest marks
SELECT MIN(marks) AS lowest_marks
FROM students;

-- Average marks
SELECT AVG(marks) AS average_marks
FROM students;

-- Total students
SELECT COUNT(*) AS total_students
FROM students;

-- Students by department
SELECT department, COUNT(*) AS student_count
FROM students
GROUP BY department;

-- Average marks by department
SELECT department, AVG(marks) AS average_marks
FROM students
GROUP BY department;

-- Departments with average marks above 80
SELECT department, AVG(marks) AS average_marks
FROM students
GROUP BY department
HAVING AVG(marks) > 80;

-- Highest scoring student
SELECT *
FROM students
ORDER BY marks DESC
LIMIT 1;

-- Lowest scoring student
SELECT *
FROM students
ORDER BY marks ASC
LIMIT 1;