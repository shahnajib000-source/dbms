CREATE DATABASE student;
USE student;

CREATE TABLE student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    department VARCHAR(255)
);

CREATE TABLE course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    credit_hour INT NOT NULL
);

CREATE TABLE enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    FOREIGN KEY (student_id)
        REFERENCES student(student_id),
    FOREIGN KEY (course_id)
        REFERENCES course(course_id)
);
INSERT INTO student (student_id, name, age, department)
VALUES
    (1, 'Najib Shah',20,'IT'),
    (2, 'Mahesh Shrestha',18,'Software'),
    (3, 'Sudeep Gautam',21,'Civil');
SELECT * FROM student

INSERT INTO course (course_id, name, credit_hour)
VALUES
    (01,'DBMS',3),
    (02,'JAVA',3),
    (03,'DSA',3);
    SELECT * FROM course

SELECT * FROM student
ORDER BY age DESC
LIMIT 1;
USE student;
SELECT * FROM student
ORDER BY age DESC
LIMIT 1;
USE student;
INSERT INTO enrollment (student_id, course_id)
VALUES
    (1, 1), 
    (1, 2),  
    (2, 2),  
    (2, 3),  
    (3, 1),  
    (3, 3);
    SELECT *FROM enrollment

USE student;
SELECT Student.name , Course.name
FROM Student 
INNER JOIN enrollment
ON Student.Student_id = enrollment.student_id
INNER JOIN course
ON course.course_id = enrollment.course_id;

USE student;
-- add address column
ALTER TABLE student
ADD address VARCHAR(255);
-- add gender column
ALTER TABLE student
ADD gender VARCHAR(10);
-- add semester
ALTER TABLE enrollment
ADD semester VARCHAR(20);
-- students age>20
SELECT *
FROM student
WHERE age > 20;
-- student from comp engineering department
SELECT *
FROM student
WHERE department = 'Computer Engineering';
INSERT INTO student (student_id, name, age, department)
VALUES
    (4, 'Hridaya Shrestha',22,'Computer Engineering');

-- age ascending
SELECT *
FROM student
ORDER BY age ASC;
-- average age of students
SELECT AVG(age) AS average_age
FROM student;
-- oldest student
SELECT *
FROM student
ORDER BY age DESC
LIMIT 1;
-- update department
UPDATE student
SET department = 'Computer Engineering'
WHERE student_id = 3;
-- display student name and enrolled courses using INNER JOIN
SELECT s.name AS student_name,
c.name AS course_name
FROM student s
INNER JOIN enrollment e
ON s.student_id = e.student_id
INNER JOIN course c
ON e.course_id = c.course_id;
-- counting student enrolled in each course
SELECT c.name AS course_name,
COUNT(e.student_id) AS total_students
FROM course c
LEFT JOIN enrollment e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.name;
--students enrolled in dbms
SELECT s.name
FROM student s
INNER JOIN enrollment e
ON s.student_id = e.student_id
INNER JOIN course c
ON e.course_id = c.course_id
WHERE c.name = 'DBMS';
-- total number of enrollments
SELECT COUNT(*) AS total_enrollments
FROM enrollment;
-- total enrollment without AS
SELECT COUNT(*)
FROM enrollment;
-- students not enrolled in any course
SELECT student.*
FROM student
LEFT JOIN enrollment
ON student.student_id = enrollment.student_id
WHERE enrollment.student_id IS NULL;
--view
CREATE VIEW student_course_view AS -- we used AS since course and student has same "name"
SELECT student.name AS student_name,
course.name AS course_name
FROM student
INNER JOIN enrollment
ON student.student_id = enrollment.student_id
INNER JOIN course
ON enrollment.course_id = course.course_id;
-- constraints
ALTER TABLE course
MODIFY name VARCHAR(100) NOT NULL;
ALTER TABLE student
ADD email VARCHAR(100);