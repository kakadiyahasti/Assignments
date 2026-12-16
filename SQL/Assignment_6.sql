-- Write a single query in `coaching_aggregates.sql` on `class_marks` that returns total_papers (COUNT), 
-- total_marks (SUM), avg_marks (AVG rounded to 2 decimals with ROUND), lowest_mark (MIN) and highest_mark 
-- (MAX). The result must be one row with 5 columns and total_papers must equal 30.

use coaching_class_db;

select * from class_marks;

select count(subject) as total_papers,
	   sum(marks_out_of_100) as total_marks,
       round(avg(marks_out_of_100),2) as avg_marks,
       min(marks_out_of_100) as lowest_mark,
       max(marks_out_of_100) as highest_mark
from class_marks;

-- Write a query for the Evening batch only that returns the lowest, highest and average 
-- attendance_pct (average rounded to 1 decimal), and a second query that counts how many 
-- papers in the whole table scored below 35. Use WHERE with aggregate functions and add both to 
-- `coaching_aggregates.sql`. Hint: `COUNT(*)` counts rows after WHERE has filtered them.
use coaching_class_db;
select * from class_marks;
select 
	min(attendence_pct) as lowest_attendence,
    max(attendence_pct) as highest_attendence,
    round(avg(attendence_pct),1) as avg_attendence
from class_marks;

select 
	count(*) as 'papers_with_<35 marks'
from class_marks
where marks_out_of_100 < 35;


-- Finish `coaching_aggregates.sql` with a query returning `distinction_pct`, the percentage of 
-- papers with marks of 75 or more, rounded to 2 decimals. Then copy the table into Excel and 
-- cross-check all your results with SUM, AVERAGE and COUNTIF. 
-- Hint: `ROUND(AVG(marks_out_of_100 >= 75)* 100, 2)` works because a true condition counts as 1.

select 
	round(avg(marks_out_of_100 >= 75)* 100, 2) as 'distinction_pct'
from class_marks;
