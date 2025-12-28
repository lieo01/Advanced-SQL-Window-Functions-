-- ==========================================
-- 1. DATABASE SETUP
-- ==========================================

CREATE TABLE Student_Performance (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    course VARCHAR(30),
    score INT,
    attendance INT,
    mentor VARCHAR(50),
    join_date DATE,
    city VARCHAR(50)
);

INSERT INTO Student_Performance VALUES 
(101, 'Aarav Mehta', 'Data Science', 88, 92, 'Dr. Sharma', '2023-06-12', 'Mumbai'),
(102, 'Riya Singh', 'Data Science', 76, 85, 'Dr. Sharma', '2023-07-01', 'Delhi'),
(103, 'Kabir Khanna', 'Python', 91, 96, 'Ms. Nair', '2023-06-20', 'Mumbai'),
(104, 'Tanvi Patel', 'SQL', 84, 89, 'Mr. Iyer', '2023-05-30', 'Bengaluru'),
(105, 'Ayesha Khan', 'Python', 67, 81, 'Ms. Nair', '2023-07-18', 'Hyderabad'),
(106, 'Dev Sharma', 'SQL', 73, 78, 'Mr. Iyer', '2023-05-28', 'Pune'),
(107, 'Arjun Verma', 'Tableau', 95, 98, 'Ms. Kapoor', '2023-06-15', 'Delhi'),
(108, 'Meera Pillai', 'Tableau', 82, 87, 'Ms. Kapoor', '2023-06-18', 'Kochi'),
(109, 'Nikhil Rao', 'Data Science', 79, 82, 'Dr. Sharma', '2023-07-05', 'Chennai'),
(110, 'Priya Desai', 'SQL', 92, 94, 'Mr. Iyer', '2023-05-27', 'Bengaluru'),
(111, 'Siddharth Jain', 'Python', 85, 90, 'Ms. Nair', '2023-07-02', 'Mumbai'),
(112, 'Sneha Kulkarni', 'Tableau', 74, 83, 'Ms. Kapoor', '2023-06-10', 'Pune'),
(113, 'Rohan Gupta', 'SQL', 89, 91, 'Mr. Iyer', '2023-05-25', 'Delhi'),
(114, 'Ishita Joshi', 'Data Science', 93, 97, 'Dr. Sharma', '2023-06-25', 'Bengaluru'),
(115, 'Yuvraj Rao', 'Python', 71, 84, 'Ms. Nair', '2023-07-12', 'Hyderabad');

-- ==========================================
-- 2. SOLUTIONS
-- ==========================================

-- Q1: Create a ranking of students based on score (highest first).
SELECT name, score, RANK() OVER (ORDER BY score DESC) as ranking
FROM Student_Performance;

-- Q2: Show each student's score and the previous student's score.
SELECT name, score, LAG(score) OVER (ORDER BY score DESC) as previous_score
FROM Student_Performance;

-- Q3: Convert names to uppercase and extract month name.
SELECT UPPER(name) as name_caps, MONTHNAME(join_date) as join_month
FROM Student_Performance;

-- Q4: Show each student's name and the next student's attendance.
SELECT name, attendance, LEAD(attendance) OVER (ORDER BY attendance) as next_attendance
FROM Student_Performance;

-- Q5: Assign students into 4 performance groups.
SELECT name, score, NTILE(4) OVER (ORDER BY score DESC) as performance_group
FROM Student_Performance;

-- Q6: For each course, assign a row number based on attendance.
SELECT name, course, attendance, 
ROW_NUMBER() OVER (PARTITION BY course ORDER BY attendance DESC) as course_rank
FROM Student_Performance;

-- Q7: Calculate days enrolled since join_date (assuming today is 2025-01-01).
SELECT name, join_date, DATEDIFF('2025-01-01', join_date) as days_enrolled
FROM Student_Performance;

-- Q8: Format join_date as "Month Year".
SELECT name, DATE_FORMAT(join_date, '%M %Y') as joined_formatted
FROM Student_Performance;

-- Q9: Replace 'Mumbai' with 'MUM'.
SELECT name, REPLACE(city, 'Mumbai', 'MUM') as short_city
FROM Student_Performance;

-- Q10: Find the highest score for each course using FIRST_VALUE.
SELECT name, course, score, 
FIRST_VALUE(score) OVER (PARTITION BY course ORDER BY score DESC) as highest_course_score
FROM Student_Performance;