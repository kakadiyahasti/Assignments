use coaching_class_db;

/* Open `coaching_class_db` and write a query in `coaching_sorting.sql` that uses DISTINCT 
to list the unique student_name values (expect 10 rows), and a second query that lists the 
unique batch and subject pairs (expect 9 rows). Hint: `DISTINCT` applies to the whole column 
list, not only the first column.*/

select distinct student_name
from class_marks;

select
	distinct student_name ,
    batch
from class_marks;

/* 
Write a leaderboard query on `class_marks` returning student_name, subject and marks_out_of_100 
sorted by marks_out_of_100 in descending order, then by student_name in ascending order for ties. 
Add it to `coaching_sorting.sql` and check that the first row holds the highest mark in the table.*/

select
	student_name,
    subject,
    marks_out_of_100
from class_marks
order by marks_out_of_100 desc,student_name asc;

/* Write a query that shows the top 5 Maths papers by marks_out_of_100 using WHERE, 
ORDER BY and LIMIT 5, and add it to `coaching_sorting.sql`. The result must have exactly 
5 rows with marks in descending order. Constraint: Do not use any aggregate function, 
because it is taught in the next session.*/

select *
from class_marks
where subject = 'maths'
order by marks_out_of_100 desc
limit 5;

/* 
Finish `coaching_sorting.sql` with a query returning page 2 of the full leaderboard 
(rows 6 to 10) using `LIMIT 5 OFFSET 5`, plus the 3 lowest attendance_pct papers 
using ORDER BY and LIMIT 3. Run the complete file and check page 2 against the first 
leaderboard query by eye.
*/

select *
from class_marks
where subject = 'maths'
order by marks_out_of_100 desc
limit 5
offset 5;

select 
	student_name,
    subject,
    attendence_pct
from class_marks
where subject = 'maths'
order by attendence_pct asc
limit 3;




