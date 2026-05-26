create database finalexam;
use finalexam;

CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    dob DATE,
    gender VARCHAR(10),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    address TEXT,
    admission_date DATE,
    department_id INT
);

INSERT INTO Students (name, dob, gender, email, phone_number, address, admission_date, department_id) VALUES
('Rahul', '2002-05-10', 'Male', 'rahul@gmail.com', '9876543210', 'Surat', '2021-06-01', 1),
('Priya', '2003-07-15', 'Female', NULL, '9876543211', 'Ahmedabad', '2022-06-01', 1),
('Amit', '2001-03-20', 'Male', 'amit@gmail.com', '9876543212', 'Vadodara', '2020-06-01', 2),
('Sneha', '2002-11-25', 'Female', 'sneha@gmail.com', '9876543213', 'Mumbai', '2021-06-01', 3),
('Karan', '2003-01-30', 'Male', NULL, '9876543214', 'Delhi', '2022-06-01', 4),
('Neha', '2002-08-19', 'Female', 'neha@gmail.com', '9876543215', 'Pune', '2021-06-01', 1);

CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    department_id INT
);

INSERT INTO Faculty (name, email, phone_number, department_id) VALUES
('Dr. Sharma', 'sharma@gmail.com', '9000000001', 1),
('Prof. Mehta', 'mehta@gmail.com', '9000000002', 2),
('Dr. Patel', 'patel@gmail.com', '9000000003', 1),
('Prof. Khan', 'khan@gmail.com', '9000000004', 3),
('Dr. Singh', 'singh@gmail.com', '9000000005', 4);

CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100)
);

INSERT INTO Departments (department_name) VALUES
('Computer Science'),
('Mechanical'),
('Commerce'),
('Electrical');


CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    faculty_id INT,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id)
);

INSERT INTO Courses (course_name, faculty_id) VALUES
('DBMS', 1),
('Data Structures', 3),
('Thermodynamics', 2),
('Accounting', 4),
('Electrical Circuits', 5);


CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    UNIQUE(student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2023-01-01'),
(1, 2, '2023-01-02'),
(2, 1, '2023-01-03'),
(2, 2, '2023-01-04'),
(3, 3, '2023-01-05'),
(4, 4, '2023-01-06'),
(5, 5, '2023-01-07'),
(6, 1, '2023-01-08');

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    attendance_date DATE,
    status VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Attendance (student_id, course_id, attendance_date, status) VALUES
(1, 1, '2024-01-01', 'Present'),
(1, 1, '2024-01-02', 'Present'),
(1, 2, '2024-01-03', 'Absent'),

(2, 1, '2024-01-01', 'Absent'),
(2, 1, '2024-01-02', 'Present'),

(3, 3, '2024-01-01', 'Late'),
(3, 3, '2024-01-02', 'Absent'),

(4, 4, '2024-01-01', 'Present'),
(4, 4, '2024-01-02', 'Present'),

(5, 5, '2024-01-01', 'Absent'),
(5, 5, '2024-01-02', 'Absent'),

(6, 1, '2024-01-01', 'Present'),
(6, 1, '2024-01-02', 'Present');

CREATE TABLE Grades (
    grade_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    marks_obtained INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Grades (student_id, course_id, marks_obtained) VALUES
(1, 1, 95),
(1, 2, 88),
(2, 1, 72),
(2, 2, 91),
(3, 3, 65),
(4, 4, 78),
(5, 5, 45),
(6, 1, 99);

1.
INSERT INTO Students (name, dob, gender, email, phone_number, address, admission_date, department_id)
VALUES ('Ravi', '2002-09-10', 'Male', 'ravi@gmail.com', '9876543200', 'Surat', '2023-06-01', 1);

UPDATE Students
SET phone_number = '9999999999'
WHERE student_id = 1;

2.
SELECT s.*
FROM Students s
JOIN Departments d ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';

+------------+-------+------------+--------+-----------------+--------------+-----------+----------------+---------------+
| student_id | name  | dob        | gender | email           | phone_number | address   | admission_date | department_id |
+------------+-------+------------+--------+-----------------+--------------+-----------+----------------+---------------+
|          1 | Rahul | 2002-05-10 | Male   | rahul@gmail.com | 9999999999   | Surat     | 2021-06-01     |             1 |
|          2 | Priya | 2003-07-15 | Female | NULL            | 9876543211   | Ahmedabad | 2022-06-01     |             1 |
|          6 | Neha  | 2002-08-19 | Female | neha@gmail.com  | 9876543215   | Pune      | 2021-06-01     |             1 |
|          7 | Ravi  | 2002-09-10 | Male   | ravi@gmail.com  | 9876543200   | Surat     | 2023-06-01     |             1 |
|          8 | Ravi  | 2002-09-10 | Male   | ravi@gmail.com  | 9876543200   | Surat     | 2023-06-01     |             1 |
+------------+-------+------------+--------+-----------------+--------------+-----------+----------------+---------------+

mysql> SELECT *
    -> FROM Grades
    -> ORDER BY marks_obtained DESC
    -> LIMIT 10;
+----------+------------+-----------+----------------+
| grade_id | student_id | course_id | marks_obtained |
+----------+------------+-----------+----------------+
|        8 |          6 |         1 |             99 |
|        1 |          1 |         1 |             95 |
|        4 |          2 |         2 |             91 |
|        2 |          1 |         2 |             88 |
|        6 |          4 |         4 |             78 |
|        3 |          2 |         1 |             72 |
|        5 |          3 |         3 |             65 |
|        7 |          5 |         5 |             45 |
+----------+------------+-----------+----------------+

SELECT student_id,
    -> (COUNT(CASE WHEN status='Present' THEN 1 END) * 100.0 / COUNT(*)) AS attendance_percentage
    -> FROM Attendance
    -> GROUP BY student_id
    -> HAVING attendance_percentage < 75;
+------------+-----------------------+
| student_id | attendance_percentage |
+------------+-----------------------+
|          1 |              66.66667 |
|          2 |              50.00000 |
|          3 |               0.00000 |
|          5 |               0.00000 |
+------------+-----------------------+

3.
SELECT g.student_id
    -> FROM Grades g
    -> JOIN (
    ->     SELECT student_id,
    ->     (COUNT(CASE WHEN status='Present' THEN 1 END) * 100.0 / COUNT(*)) AS att
    ->     FROM Attendance
    ->     GROUP BY student_id
    -> ) a ON g.student_id = a.student_id
    -> WHERE a.att < 50 AND g.marks_obtained < 50;
+------------+
| student_id |
+------------+
|          5 |
+------------+

SELECT DISTINCT student_id
    -> FROM Grades
    -> WHERE marks_obtained > 90
    -> OR student_id IN (
    ->     SELECT student_id
    ->     FROM Attendance
    ->     GROUP BY student_id
    ->     HAVING COUNT(*) = SUM(status='Present')
    -> );
+------------+
| student_id |
+------------+
|          1 |
|          2 |
|          4 |
|          6 |
+------------+


mysql> SELECT *
    -> FROM Faculty
    -> WHERE faculty_id NOT IN (SELECT faculty_id FROM Courses);
Empty set (0.017 sec)

4.
SELECT * FROM Students
    -> ORDER BY name ASC;
+------------+-------+------------+--------+-----------------+--------------+-----------+----------------+---------------+
| student_id | name  | dob        | gender | email           | phone_number | address   | admission_date | department_id |
+------------+-------+------------+--------+-----------------+--------------+-----------+----------------+---------------+
|          3 | Amit  | 2001-03-20 | Male   | amit@gmail.com  | 9876543212   | Vadodara  | 2020-06-01     |             2 |
|          5 | Karan | 2003-01-30 | Male   | NULL            | 9876543214   | Delhi     | 2022-06-01     |             4 |
|          6 | Neha  | 2002-08-19 | Female | neha@gmail.com  | 9876543215   | Pune      | 2021-06-01     |             1 |
|          2 | Priya | 2003-07-15 | Female | NULL            | 9876543211   | Ahmedabad | 2022-06-01     |             1 |
|          1 | Rahul | 2002-05-10 | Male   | rahul@gmail.com | 9999999999   | Surat     | 2021-06-01     |             1 |
|          7 | Ravi  | 2002-09-10 | Male   | ravi@gmail.com  | 9876543200   | Surat     | 2023-06-01     |             1 |
|          8 | Ravi  | 2002-09-10 | Male   | ravi@gmail.com  | 9876543200   | Surat     | 2023-06-01     |             1 |
|          4 | Sneha | 2002-11-25 | Female | sneha@gmail.com | 9876543213   | Mumbai    | 2021-06-01     |             3 |
+------------+-------+------------+--------+-----------------+--------------+-----------+----------------+---------------+

SELECT department_id, COUNT(*) AS total_students
    -> FROM Students
    -> GROUP BY department_id;
+---------------+----------------+
| department_id | total_students |
+---------------+----------------+
|             1 |              5 |
|             2 |              1 |
|             3 |              1 |
|             4 |              1 |
+---------------+----------------+


mysql> SELECT course_id, AVG(marks_obtained) AS avg_marks
    -> FROM Grades
    -> GROUP BY course_id;
+-----------+-----------+
| course_id | avg_marks |
+-----------+-----------+
|         1 |   88.6667 |
|         2 |   89.5000 |
|         3 |   65.0000 |
|         4 |   78.0000 |
|         5 |   45.0000 |
+-----------+-----------+

5.
 SELECT student_id,
    -> AVG(CASE WHEN status='Present' THEN 1 ELSE 0 END) * 100 AS attendance_percentage
    -> FROM Attendance
    -> GROUP BY student_id;
+------------+-----------------------+
| student_id | attendance_percentage |
+------------+-----------------------+
|          1 |               66.6667 |
|          2 |               50.0000 |
|          3 |                0.0000 |
|          4 |              100.0000 |
|          5 |                0.0000 |
|          6 |              100.0000 |
+------------+-----------------------+

mysql> SELECT course_id,
    -> MAX(marks_obtained) AS highest,
    -> MIN(marks_obtained) AS lowest
    -> FROM Grades
    -> GROUP BY course_id;
+-----------+---------+--------+
| course_id | highest | lowest |
+-----------+---------+--------+
|         1 |      99 |     72 |
|         2 |      91 |     88 |
|         3 |      65 |     65 |
|         4 |      78 |     78 |
|         5 |      45 |     45 |
+-----------+---------+--------+

mysql> SELECT department_id, COUNT(*)
    -> FROM Students
    -> GROUP BY department_id;
+---------------+----------+
| department_id | COUNT(*) |
+---------------+----------+
|             1 |        5 |
|             2 |        1 |
|             3 |        1 |
|             4 |        1 |
+---------------+----------+

6.
ALTER TABLE Enrollments
    -> ADD CONSTRAINT unique_enrollment UNIQUE(student_id, course_id);
Query OK, 0 rows affected, 1 warning (0.691 sec)
Records: 0  Duplicates: 0  Warnings: 1

mysql> select *from Enrollments;
+---------------+------------+-----------+-----------------+
| enrollment_id | student_id | course_id | enrollment_date |
+---------------+------------+-----------+-----------------+
|             1 |          1 |         1 | 2023-01-01      |
|             2 |          1 |         2 | 2023-01-02      |
|             3 |          2 |         1 | 2023-01-03      |
|             4 |          2 |         2 | 2023-01-04      |
|             5 |          3 |         3 | 2023-01-05      |
|             6 |          4 |         4 | 2023-01-06      |
|             7 |          5 |         5 | 2023-01-07      |
|             8 |          6 |         1 | 2023-01-08      |
+---------------+------------+-----------+-----------------+

 7.
 
 SELECT s.name, d.department_name
    -> FROM Students s
    -> INNER JOIN Departments d
    -> ON s.department_id = d.department_id;
+-------+------------------+
| name  | department_name  |
+-------+------------------+
| Rahul | Computer Science |
| Priya | Computer Science |
| Amit  | Mechanical       |
| Sneha | Commerce         |
| Karan | Electrical       |
| Neha  | Computer Science |
| Ravi  | Computer Science |
| Ravi  | Computer Science |
+-------+------------------+

 SELECT s.*
    -> FROM Students s
    -> LEFT JOIN Enrollments e
    -> ON s.student_id = e.student_id
    -> WHERE e.student_id IS NULL;
+------------+------+------------+--------+----------------+--------------+---------+----------------+---------------+
| student_id | name | dob        | gender | email          | phone_number | address | admission_date | department_id |
+------------+------+------------+--------+----------------+--------------+---------+----------------+---------------+
|          7 | Ravi | 2002-09-10 | Male   | ravi@gmail.com | 9876543200   | Surat   | 2023-06-01     |             1 |
|          8 | Ravi | 2002-09-10 | Male   | ravi@gmail.com | 9876543200   | Surat   | 2023-06-01     |             1 |
+------------+------+------------+--------+----------------+--------------+---------+----------------+---------------+

mysql> SELECT c.*
    -> FROM Faculty f
    -> RIGHT JOIN Courses c
    -> ON f.faculty_id = c.faculty_id
    -> WHERE f.faculty_id IS NULL;
Empty set (0.015 sec)

mysql> SELECT s.*
    -> FROM Students s
    -> LEFT JOIN Grades g ON s.student_id = g.student_id
    -> WHERE g.student_id IS NULL;
+------------+------+------------+--------+----------------+--------------+---------+----------------+---------------+
| student_id | name | dob        | gender | email          | phone_number | address | admission_date | department_id |
+------------+------+------------+--------+----------------+--------------+---------+----------------+---------------+
|          7 | Ravi | 2002-09-10 | Male   | ravi@gmail.com | 9876543200   | Surat   | 2023-06-01     |             1 |
|          8 | Ravi | 2002-09-10 | Male   | ravi@gmail.com | 9876543200   | Surat   | 2023-06-01     |             1 |
+------------+------+------------+--------+----------------+--------------+---------+----------------+---------------+

8.
mysql> SELECT *
    -> FROM Grades
    -> WHERE marks_obtained > (
    ->     SELECT AVG(marks_obtained) FROM Grades
    -> );
+----------+------------+-----------+----------------+
| grade_id | student_id | course_id | marks_obtained |
+----------+------------+-----------+----------------+
|        1 |          1 |         1 |             95 |
|        2 |          1 |         2 |             88 |
|        4 |          2 |         2 |             91 |
|        8 |          6 |         1 |             99 |
+----------+------------+-----------+----------------+

mysql> SELECT *
    -> FROM Courses
    -> WHERE faculty_id IN (
    ->     SELECT faculty_id FROM Faculty WHERE 5 <= 5
    -> );
+-----------+---------------------+------------+
| course_id | course_name         | faculty_id |
+-----------+---------------------+------------+
|         1 | DBMS                |          1 |
|         2 | Data Structures     |          3 |
|         3 | Thermodynamics      |          2 |
|         4 | Accounting          |          4 |
|         5 | Electrical Circuits |          5 |
+-----------+---------------------+------------+

mysql> SELECT student_id
    -> FROM Attendance
    -> WHERE status='Absent'
    -> GROUP BY student_id
    -> HAVING COUNT(*) > 10;
Empty set (0.019 sec)

9.
SELECT MONTH(attendance_date) FROM Attendance;
+------------------------+
| MONTH(attendance_date) |
+------------------------+
|                      1 |
|                      1 |
|                      1 |
|                      1 |
|                      1 |
|                      1 |
|                      1 |
|                      1 |
|                      1 |
|                      1 |
|                      1 |
|                      1 |
|                      1 |
+------------------------+


SELECT TIMESTAMPDIFF(YEAR, admission_date, CURDATE()) AS years
FROM Students;
+-------+
| years |
+-------+
|     4 |
|     3 |
|     5 |
|     4 |
|     3 |
|     4 |
|     2 |
|     2 |
+-------+

 SELECT DATE_FORMAT(attendance_date, '%d-%m-%Y')
    -> FROM Attendance;
+------------------------------------------+
| DATE_FORMAT(attendance_date, '%d-%m-%Y') |
+------------------------------------------+
| 01-01-2024                               |
| 02-01-2024                               |
| 03-01-2024                               |
| 01-01-2024                               |
| 02-01-2024                               |
| 01-01-2024                               |
| 02-01-2024                               |
| 01-01-2024                               |
| 02-01-2024                               |
| 01-01-2024                               |
| 02-01-2024                               |
| 01-01-2024                               |
| 02-01-2024                               |
+------------------------------------------+

10.

SELECT UPPER(name) FROM Faculty;
+-------------+
| UPPER(name) |
+-------------+
| DR. SHARMA  |
| PROF. MEHTA |
| DR. PATEL   |
| PROF. KHAN  |
| DR. SINGH   |
+-------------+

11.

SELECT student_id, marks_obtained,
CASE
    WHEN marks_obtained > 90 THEN 'Excellent'
    WHEN marks_obtained BETWEEN 75 AND 90 THEN 'Good'
    ELSE 'Needs Improvement'
END AS performance
FROM Grades;
+------------+----------------+-------------------+
| student_id | marks_obtained | performance       |
+------------+----------------+-------------------+
|          1 |             95 | Excellent         |
|          1 |             88 | Good              |
|          2 |             72 | Needs Improvement |
|          2 |             91 | Excellent         |
|          3 |             65 | Needs Improvement |
|          4 |             78 | Good              |
|          5 |             45 | Needs Improvement |
|          6 |             99 | Excellent         |
+------------+----------------+-------------------+

SELECT student_id,
CASE
    WHEN (COUNT(CASE WHEN status='Present' THEN 1 END)100/COUNT()) > 80 THEN 'Regular'
    WHEN (COUNT(CASE WHEN status='Present' THEN 1 END)100/COUNT()) BETWEEN 50 AND 80 THEN 'Irregular'
    ELSE 'Defaulter'
END AS category
FROM Attendance
GROUP BY student_id;


