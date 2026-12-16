-- Write a query in `coaching_groupby.sql` that groups `class_marks` by batch and returns batch, 
-- papers (COUNT), avg_marks (rounded to 1 decimal) and best_mark (MAX), sorted by avg_marks from highest 
-- to lowest. The result must have exactly 3 rows. 
-- Hint: Every non-aggregated column in SELECT must appear in GROUP BY.
use coaching_class_db;
select * from class_marks;

select 
    batch,
	count(subject) as papers,
    round(avg(marks_out_of_100)) as avg_marks,
    max(marks_out_of_100) as highest_marks
from class_marks
group by batch
order by avg_marks desc;


-- Write a query that groups by subject and batch and keeps only the groups with avg_marks of at least 60 
-- and at least 3 papers, using HAVING. Add it to `coaching_groupby.sql` and add a comment with the number of 
-- groups that HAVING removed compared with the unfiltered version.

select 
	subject,
    batch,
    avg(marks_out_of_100) as avg_marks
from class_marks
group by subject,batch
having avg_marks > 60 and count(subject) > 3;


-- Write a query on papers taken on or after '2026-09-01' that groups by batch and keeps batches with 
-- avg_attendance above 70. Use WHERE for the date and HAVING for the average in the same query. Add it to 
-- `coaching_groupby.sql`. 
-- Constraint: Do not put an aggregate function inside WHERE.
select * from class_marks;
select 
	batch,
    avg(attendence_pct) as avg_attendence,
    exam_date
from class_marks
where exam_date > '2026-09-01'
group by batch,exam_date
having avg_attendence > 70;


-- Finish `coaching_groupby.sql` with a toppers query that groups by student_name and returns papers,
-- avg_marks and best_mark for students whose avg_marks is at least 70, sorted by avg_marks descending with 
-- LIMIT 5. Run the whole file and confirm at least 3 students appear.

select * from class_marks;

select
	student_name,
    subject,
    avg(marks_out_of_100) as avg_marks,
    max(marks_out_of_100) as best_marks
from class_marks
group by subject,student_name
having avg_marks > 70
limit 5;


-- 
