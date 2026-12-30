/*Create a database `gym_membership_db` and a table `members` (member_id primary key, member_name, joined_on DATE, 
plan_months INT, last_visit DATE) in `gym_dates.sql`. Insert 15 fictional members who joined between 
2025-06-01 and 2026-10-31, with plan_months of 1, 3, 6 or 12, last_visit dates between 2026-09-01 and 2026-11-15, 
and at least 3 memberships expiring in December 2026.*/

CREATE DATABASE IF NOT EXISTS gym_membership_db;
USE gym_membership_db;

CREATE TABLE members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100),
    joined_on DATE,
    plan_months INT,
    last_visit DATE
);

INSERT INTO members
(member_id, member_name, joined_on, plan_months, last_visit)
VALUES
(1, 'Aarav Patel',   '2025-12-10', 12, '2026-11-12'),
(2, 'Diya Shah',     '2026-06-15',  6, '2026-11-10'),
(3, 'Rohan Mehta',   '2026-09-01',  3, '2026-11-08'),
(4, 'Anaya Joshi',   '2026-10-05',  1, '2026-11-15'),
(5, 'Vivaan Desai',  '2025-12-20', 12, '2026-10-25'),
(6, 'Kiara Patel',   '2026-07-01',  6, '2026-10-20'),
(7, 'Arjun Shah',    '2026-08-15',  3, '2026-10-18'),
(8, 'Myra Mehta',    '2026-10-01',  1, '2026-10-15'),
(9, 'Ishaan Joshi',  '2025-11-15', 12, '2026-10-10'),
(10, 'Sara Desai',   '2026-05-20',  6, '2026-10-05'),
(11, 'Reyansh Patel', '2026-09-10', 3, '2026-09-25'),
(12, 'Aadhya Shah',  '2026-10-20',  1, '2026-09-20'),
(13, 'Kabir Mehta',  '2025-06-15', 12, '2026-09-15'),
(14, 'Ira Joshi',    '2026-04-01',  6, '2026-09-10'),
(15, 'Dev Desai',    '2026-08-01',  3, '2026-09-05');

-- Display all members
SELECT * FROM members;

/*Write a query in `gym_dates.sql` returning member_name, `join_year`, `join_month` and `join_day` 
(using YEAR, MONTH and DAY), `checked_at` (using NOW()) and `today_only` (using DATE(NOW())). The result must have 15 rows. 
Hint: `NOW()` returns date and time, `DATE()` keeps only the date.*/

SELECT
    member_name,
    YEAR(joined_on) AS join_year,
    MONTH(joined_on) AS join_month,
    DAY(joined_on) AS join_day,
    NOW() AS checked_at,
    DATE(NOW()) AS today_only
FROM members;

/*Write a query that returns member_name, `expiry_date` using `DATE_ADD(joined_on, INTERVAL plan_months MONTH)` and 
`reminder_date` using DATE_SUB to give 7 days before expiry. Add it to `gym_dates.sql`. Both columns must hold valid dates 
for all 15 rows, and you check two rows by hand on a calendar.*/

SELECT
    member_name,
    DATE_ADD(joined_on, INTERVAL plan_months MONTH) AS expiry_date,
    DATE_SUB(
        DATE_ADD(joined_on, INTERVAL plan_months MONTH),
        INTERVAL 7 DAY
    ) AS reminder_date
FROM members;

/*Finish `gym_dates.sql` with a query that uses DATEDIFF and the fixed reference date '2026-11-30' to return 
members whose expiry_date falls within the 30 days after that date, with `days_left`. Run the whole file and 
make sure at least 2 members are returned. Hint: Repeat the expiry expression, since an alias cannot be used in WHERE.*/

SELECT
    member_name,
    DATE_ADD(joined_on, INTERVAL plan_months MONTH) AS expiry_date,
    DATEDIFF(
        DATE_ADD(joined_on, INTERVAL plan_months MONTH),
        '2026-11-30'
    ) AS days_left
FROM members
WHERE DATEDIFF(
    DATE_ADD(joined_on, INTERVAL plan_months MONTH),
    '2026-11-30'
) BETWEEN 1 AND 30
ORDER BY expiry_date;
