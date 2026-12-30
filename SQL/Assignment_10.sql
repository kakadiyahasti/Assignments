-- Create a database `fest_registrations_db` with tables `online_registrations` and `counter_registrations`, 
-- both with reg_id, student_name, college, event_name, fee_inr and reg_date, in `fest_union.sql`. Insert 12 
-- rows in each for a fictional college fest, with fees from 100 to 500, and exactly 4 students who appear 
-- in both tables for the same event. Hint: Use made-up college names such as 'Sunrise Arts College'.

-- Create the database
CREATE DATABASE IF NOT EXISTS fest_registrations_db;
USE fest_registrations_db;



-- Drop tables if they already exist (for clean re-runs)
DROP TABLE IF EXISTS online_registrations;
DROP TABLE IF EXISTS counter_registrations;

-- Create online_registrations table
CREATE TABLE online_registrations (
    reg_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    college VARCHAR(120) NOT NULL,
    event_name VARCHAR(100) NOT NULL,
    fee_inr INT NOT NULL CHECK (fee_inr BETWEEN 100 AND 500),
    reg_date DATE NOT NULL
);

-- Create counter_registrations table
CREATE TABLE counter_registrations (
    reg_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    college VARCHAR(120) NOT NULL,
    event_name VARCHAR(100) NOT NULL,
    fee_inr INT NOT NULL CHECK (fee_inr BETWEEN 100 AND 500),
    reg_date DATE NOT NULL
);

-- Insert 12 rows into online_registrations
INSERT INTO online_registrations (reg_id, student_name, college, event_name, fee_inr, reg_date) VALUES
(101, 'Aarav Mehta', 'Sunrise Arts College', 'Solo Singing', 250, '2026-02-01'),
(102, 'Diya Patel', 'Silver Oak Institute', 'Battle of Bands', 500, '2026-02-01'),
(103, 'Rohan Verma', 'Greenfield Science College', 'Code Sprint', 300, '2026-02-02'),
(104, 'Sneha Nair', 'Maple Leaf University', 'Street Dance', 400, '2026-02-02'),
(105, 'Kabir Joshi', 'Crescent Commerce College', 'Photography Contest', 150, '2026-02-03'),
(106, 'Ananya Iyer', 'Horizon Tech Academy', 'Debate Championship', 200, '2026-02-03'),
(107, 'Vikram Desai', 'Bluebell Engineering College', 'Robo Race', 450, '2026-02-04'),
(108, 'Meera Shah', 'Sunrise Arts College', 'Poster Making', 100, '2026-02-04'),
(109, 'Siddharth Rao', 'Pinecrest College', 'Chess Tournament', 150, '2026-02-05'),
(110, 'Tanvi Kulkarni', 'Riverdale College of Arts', 'Fashion Show', 350, '2026-02-05'),
(111, 'Arjun Malhotra', 'Oakwood Business School', 'Quiz Bowl', 200, '2026-02-06'),
(112, 'Ishita Banerjee', 'Emerald Design Institute', 'Short Film Screening', 300, '2026-02-06');

-- Insert 12 rows into counter_registrations
-- Exactly 4 students (Aarav Mehta, Rohan Verma, Ananya Iyer, Vikram Desai) appear in both tables for the same event
INSERT INTO counter_registrations (reg_id, student_name, college, event_name, fee_inr, reg_date) VALUES
(201, 'Aarav Mehta', 'Sunrise Arts College', 'Solo Singing', 250, '2026-02-07'),
(202, 'Rohan Verma', 'Greenfield Science College', 'Code Sprint', 300, '2026-02-07'),
(203, 'Ananya Iyer', 'Horizon Tech Academy', 'Debate Championship', 200, '2026-02-08'),
(204, 'Vikram Desai', 'Bluebell Engineering College', 'Robo Race', 450, '2026-02-08'),
(205, 'Neha Kapoor', 'Silver Oak Institute', 'Classical Dance', 350, '2026-02-09'),
(206, 'Karan Singh', 'Maple Leaf University', 'Stand-Up Comedy', 250, '2026-02-09'),
(207, 'Pooja Trivedi', 'Crescent Commerce College', 'Rangoli Making', 100, '2026-02-10'),
(208, 'Devansh Gupta', 'Pinecrest College', 'Gaming Tournament', 400, '2026-02-10'),
(209, 'Riya Sengupta', 'Riverdale College of Arts', 'Creative Writing', 150, '2026-02-11'),
(210, 'Harshvardhan Gill', 'Oakwood Business School', 'Treasure Hunt', 200, '2026-02-11'),
(211, 'Simran Kaur', 'Emerald Design Institute', 'Mehendi Art', 120, '2026-02-12'),
(212, 'Pranav Menon', 'Sunrise Arts College', 'Open Mic Poetry', 180, '2026-02-12');

select * from online_registrations;
select * from counter_registrations;

-- Write a UNION ALL query in `fest_union.sql` that combines both tables into one list with a `source` 
-- column holding 'Online' or 'Counter', sorted by reg_date. The result must have 24 rows. 
-- Hint: Add a literal like `'Online' AS source` in each SELECT, and put ORDER BY only after the last SELECT.

SELECT
    reg_id,
    student_name,
    college,
    event_name,
    fee_inr,
    reg_date,
    'Online' AS source
FROM online_registrations
UNION ALL
SELECT
    reg_id,
    student_name,
    college,
    event_name,
    fee_inr,
    reg_date,
    'Counter' AS source
FROM counter_registrations
ORDER BY reg_date ASC, reg_id ASC;

-- Write a UNION query returning only student_name, college and event_name from both tables, so that the 
-- 4 duplicate registrations appear once. Add it to `fest_union.sql`. The result must have 20 rows. Add 
-- a comment with the row count of the matching UNION ALL query, which is 24.

select 
	student_name,
    college,
    event_name
from online_registrations

union

select 
	student_name,
    college,
    event_name
from counter_registrations;

/*Finish `fest_union.sql` by creating `workshop_registrations` with 6 rows and its columns in a different order, 
then combine all three tables with UNION ALL by listing columns in the same order every time, with a `source` 
column. The final result must have 30 rows. Run the whole file and submit it.
*/ 

CREATE TABLE workshop_registrations (
    reg_id INT PRIMARY KEY,
    event_name VARCHAR(100),
    student_name VARCHAR(100),
    fee_inr INT,
    college VARCHAR(100),
    reg_date DATE
);

INSERT INTO workshop_registrations
(reg_id, event_name, student_name, fee_inr, college, reg_date)
VALUES
(301, 'Group Dance', 'Aditi Sharma', 300, 'Sunrise Arts College', '2026-02-13'),
(302, 'Tech Quiz', 'Manav Shah', 250, 'Silver Oak Institute', '2026-02-13'),
(303, 'Fashion Design', 'Kavya Rao', 400, 'Maple Leaf University', '2026-02-14'),
(304, 'Battle of Poems', 'Ishaan Patel', 150, 'Greenfield Science College', '2026-02-14'),
(305, 'Photography Contest', 'Nisha Desai', 200, 'Horizon Tech Academy', '2026-02-15'),
(306, 'Short Film Screening', 'Reyansh Joshi', 350, 'Emerald Design Institute', '2026-02-15'),
(307, 'Street Play', 'Priya Mehta', 200, 'Sunrise Arts College', '2026-02-16'),
(308, 'Web Development', 'Kunal Patel', 350, 'Silver Oak Institute', '2026-02-16'),
(309, 'Creative Writing', 'Riya Shah', 150, 'Maple Leaf University', '2026-02-17'),
(310, 'Photography Workshop', 'Dev Joshi', 250, 'Horizon Tech Academy', '2026-02-17');

SELECT * FROM workshop_registrations;

USE fest_registrations_db;

-- Create the workshop_registrations table
DROP TABLE IF EXISTS workshop_registrations;

CREATE TABLE workshop_registrations (
    reg_id INT PRIMARY KEY,
    event_name VARCHAR(100),
    student_name VARCHAR(100),
    fee_inr INT,
    college VARCHAR(100),
    reg_date DATE
);

-- Insert 6 workshop registrations
INSERT INTO workshop_registrations
(reg_id, event_name, student_name, fee_inr, college, reg_date)
VALUES
(301, 'Group Dance', 'Aditi Sharma', 300, 'Sunrise Arts College', '2026-02-13'),
(302, 'Tech Quiz', 'Manav Shah', 250, 'Silver Oak Institute', '2026-02-13'),
(303, 'Fashion Design', 'Kavya Rao', 400, 'Maple Leaf University', '2026-02-14'),
(304, 'Battle of Poems', 'Ishaan Patel', 150, 'Greenfield Science College', '2026-02-14'),
(305, 'Photography Contest', 'Nisha Desai', 200, 'Horizon Tech Academy', '2026-02-15'),
(306, 'Short Film Screening', 'Reyansh Joshi', 350, 'Emerald Design Institute', '2026-02-15');

-- Display all three tables
SELECT * FROM online_registrations;
SELECT * FROM counter_registrations;
SELECT * FROM workshop_registrations;

-- Combine all three tables using UNION ALL
SELECT
    reg_id,
    student_name,
    college,
    event_name,
    fee_inr,
    reg_date,
    'Online' AS source
FROM online_registrations

UNION ALL

SELECT
    reg_id,
    student_name,
    college,
    event_name,
    fee_inr,
    reg_date,
    'Counter' AS source
FROM counter_registrations

UNION ALL

SELECT
    reg_id,
    student_name,
    college,
    event_name,
    fee_inr,
    reg_date,
    'Workshop' AS source
FROM workshop_registrations

ORDER BY reg_date ASC, reg_id ASC;