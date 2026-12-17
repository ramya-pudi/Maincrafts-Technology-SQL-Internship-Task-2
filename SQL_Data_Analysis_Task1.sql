-- 1. Create a database named StudentManagement.
create database StudentManagement;

Use StudentManagement;

-- 2. Create a Students table with StudentID as Primary Key
--    and Auto Increment.
--    Include Name, Gender, Age, Grade, MathScore,
--    ScienceScore and EnglishScore.
create table Students(
student_id int PRIMARY KEY Auto_increment,
Name VARCHAR(50),
Gender CHAR(1),
Age INT,
Grade VARCHAR(2),
MathScore INT,
ScienceScore INT,
EnglishScore INT);

-- 3. Insert at least 10 student records with different
--    names, genders, ages, grades and subject scores.
insert into Students(Name,Gender,Age,Grade,Mathscore,Sciencescore,
EnglishScore)
values('Ramya', 'F', 21, 'A', 92, 88, 90),
('Anjali', 'F', 20, 'B', 75, 80, 78),
('Rahul', 'M', 21, 'A', 85, 90, 88),
('Kiran', 'M', 20, 'C', 65, 70, 68),
('Priya', 'F', 21, 'A', 95, 92, 94),
('Arjun', 'M', 22, 'B', 78, 82, 80),
('Sneha', 'F', 20, 'B', 82, 85, 80),
('Vikram', 'M', 21, 'C', 60, 65, 62),
('Divya', 'F', 22, 'A', 90, 95, 92),
('Rohit', 'M', 20, 'B', 80, 78, 85),
('Meena', 'F', 21, 'C', 68, 72, 70),
('Suresh', 'M', 22, 'A', 88, 91, 89);

-- 1. Show all student details.
select*from Students;

-- 2. Find the average score in each subject.
select
Avg(MathScore) as average_math,
Avg(EnglishScore) as average_English,
Avg(ScienceScore) as average_Science
from students;

-- 3. Find the top performer (highest total score).
select
Student_id,
Name,
Mathscore+ EnglishScore+ ScienceScore as totalScore
from students
order by totalScore DESC
limit 1;

-- 4. Count students per grade.
select
Grade,
count(*) as Totalcount
from students
group by Grade;

-- 5. Find the average score by gender.
select
Gender,
avg(MathScore+EnglishScore+ScienceScore)/3 as AverageScore
from students
group by Gender;

-- 6. Display students with MathScore greater than 80.
select 
student_id,
Name,
MathScore
from students
where MathScore >80;

-- 7. Update a student's grade.
UPDATE Students
SET Grade = 'A'
WHERE student_id IN (
    SELECT student_id
    FROM (
        SELECT student_id
        FROM Students
        WHERE ScienceScore >= 80
    ) AS temp
);

select*from students;

create table Course(
course_id INT PRIMARY KEY,
course_name VARCHAR(20)
)

---DESCRIBE students;---

ALTER TABLE Course
MODIFY course_id INT NOT NULL;

ALTER TABLE Course
ADD PRIMARY KEY (course_id);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    grade INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Course (course_id, course_name)
VALUES
(101, 'Java'),
(102, 'Python'),
(103, 'SQL'),
(104, 'Web Development');

INSERT INTO Enrollment (student_id, course_id, grade)
VALUES
(1, 101, 85),
(1, 102, 90),
(2, 101, 78),
(2, 103, 65),
(3, 102, 92),
(3, 104, 88),
(4, 101, 35),
(4, 103, 45),
(5, 102, 95),
(5, 104, 89),
(6, 101, 72),
(6, 103, 80),
(7, 102, 30),
(7, 104, 55),
(8, 101, 88),
(8, 103, 91),
(9, 102, 76),
(9, 104, 82),
(10, 101, 25),
(10, 103, 60),
(11, 102, 84),
(11, 104, 93),
(12, 101, 68),
(12, 103, 75);

SELECT * FROM Course;

SELECT * FROM Enrollment;

-- Question 1: List all students enrolled in each course,
-- including their student names, course names, and grades.
SELECT
    s.student_id,
    s.Name AS student_name,
    c.course_name,
    e.grade
FROM Enrollment e
JOIN Students s
    ON e.student_id = s.student_id
JOIN Course c
    ON e.course_id = c.course_id;

-- Question 2: Calculate the average grade for each course.
SELECT
    c.course_name,
    AVG(e.grade) AS average_grade
FROM Enrollment e
JOIN Course c
    ON e.course_id = c.course_id
GROUP BY c.course_id, c.course_name;

-- Question 3: Find the top 3 students overall based on their average grades.
SELECT
    s.student_id,
    s.Name,
    AVG(e.grade) AS average_grade
FROM Students s
JOIN Enrollment e
    ON s.student_id = e.student_id
GROUP BY s.student_id, s.Name
ORDER BY average_grade DESC
LIMIT 3;

-- Question 4: Count the number of students who failed (grade below 40).
SELECT
    COUNT(DISTINCT student_id) AS failed_students
FROM Enrollment
WHERE grade < 40;
