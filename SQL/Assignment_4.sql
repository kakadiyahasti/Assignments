/* 
Create a database `coaching_class_db` and a table `class_marks` (mark_id INT primary key, 
student_name, batch, subject, marks_out_of_100 INT, attendance_pct INT, exam_date DATE) in 
`coaching_setup.sql`. Insert 30 rows for 10 fictional students, each with Maths, Science 
and English papers, 3 or 4 students per batch (Morning, Evening, Weekend), marks from 28 to 98, 
attendance from 55 to 98, exam_date between 2026-08-01 and 2026-10-31, at least 3 names starting 
with A and at least 3 students averaging above 70. 
Hint: Use one multi-row INSERT.*/

create database if not exists coaching_class_db;
use coaching_class_db;

create table class_marks(
					mark_id int primary key,
                    student_name varchar(50),
                    batch varchar(50),
                    subject varchar(30),
                    marks_out_of_100 int,
                    attendence_pct int,
                    exam_date date );
                    

INSERT INTO class_marks (mark_id, student_name, batch, subject, marks_out_of_100, attendence_pct, exam_date) VALUES
    
    (1, 'Aarav Sharma', 'Morning', 'Maths', 92, 95, '2026-08-10'),
    (2, 'Aarav Sharma', 'Morning', 'Science', 88, 95, '2026-09-12'),
    (3, 'Aarav Sharma', 'Morning', 'English', 85, 96, '2026-10-15'),
    (4, 'Ananya Patel', 'Morning', 'Maths', 74, 88, '2026-08-10'),
    (5, 'Ananya Patel', 'Morning', 'Science', 80, 90, '2026-09-12'),
    (6, 'Ananya Patel', 'Morning', 'English', 78, 89, '2026-10-15'),
    (7, 'Arjun Verma', 'Morning', 'Maths', 45, 68, '2026-08-10'),
    (8, 'Arjun Verma', 'Morning', 'Science', 54, 70, '2026-09-12'),
    (9, 'Arjun Verma', 'Morning', 'English', 58, 72, '2026-10-15'),
    (10, 'Aditi Nair', 'Morning', 'Maths', 98, 98, '2026-08-10'),
    (11, 'Aditi Nair', 'Morning', 'Science', 94, 97, '2026-09-12'),
    (12, 'Aditi Nair', 'Morning', 'English', 89, 98, '2026-10-15'),
    (13, 'Rohan Desai', 'Evening', 'Maths', 61, 76, '2026-08-18'),
    (14, 'Rohan Desai', 'Evening', 'Science', 65, 78, '2026-09-20'),
    (15, 'Rohan Desai', 'Evening', 'English', 64, 75, '2026-10-22'),
    (16, 'Sneha Iyer', 'Evening', 'Maths', 79, 91, '2026-08-18'),
    (17, 'Sneha Iyer', 'Evening', 'Science', 83, 92, '2026-09-20'),
    (18, 'Sneha Iyer', 'Evening', 'English', 82, 90, '2026-10-22'),
    (19, 'Vikram Joshi', 'Evening', 'Maths', 28, 55, '2026-08-18'),
    (20, 'Vikram Joshi', 'Evening', 'Science', 38, 58, '2026-09-20'),
    (21, 'Vikram Joshi', 'Evening', 'English', 44, 60, '2026-10-22'),
    (22, 'Priya Menon', 'Weekend', 'Maths', 72, 85, '2026-08-23'),
    (23, 'Priya Menon', 'Weekend', 'Science', 76, 86, '2026-09-27'),
    (24, 'Priya Menon', 'Weekend', 'English', 77, 84, '2026-10-25'),
    (25, 'Kabir Malhotra', 'Weekend', 'Maths', 55, 71, '2026-08-23'),
    (26, 'Kabir Malhotra', 'Weekend', 'Science', 52, 69, '2026-09-27'),
    (27, 'Kabir Malhotra', 'Weekend', 'English', 66, 74, '2026-10-25'),
    (28, 'Meera Krishnan', 'Weekend', 'Maths', 67, 81, '2026-08-23'),
    (29, 'Meera Krishnan', 'Weekend', 'Science', 64, 80, '2026-09-27'),
    (30, 'Meera Krishnan', 'Weekend', 'English', 73, 83, '2026-10-25');
    
/*
Write a name-search query in `coaching_patterns.sql` that returns student_name, 
subject and marks_out_of_100 for students whose name starts with 'A' or contains 
'sh' anywhere, using LIKE with `%`. Then add a second query using `_` to match 
names with exactly five letters. Each query must return at least one row. 
*/

select
	student_name,
    subject,
    marks_out_of_100
from class_marks
where student_name like 'A%' or student_name like '%sh%';

select
	student_name,
    subject,
    marks_out_of_100
from class_marks
where student_name like '____________';

/* 
Write a query returning mark_id, student_name and marks_out_of_100 for papers with marks 
between 60 and 80 inclusive and exam_date between '2026-09-01' and '2026-09-30', using 
BETWEEN twice. Add it to `coaching_patterns.sql` and add a comment with the row count. */

select 
	mark_id,
    student_name,
    marks_out_of_100
from class_marks
where (marks_out_of_100 between 60 and 80) and (exam_date between '2026-09-01' and '2026-09-30');

/* Finish `coaching_patterns.sql` with a scholarship shortlist query that returns papers 
where subject IN ('Maths', 'Science'), batch IN ('Morning', 'Weekend') and marks_out_of_100 
is at least 75. Run the whole file and make sure every query returns rows. 
Constraint: Do not use OR to match the multiple values.*/ 

select *
from class_marks
where subject in ('maths','science') and
	  batch in ('morning','weekend') and
      marks_out_of_100 >= 75 ;
      
