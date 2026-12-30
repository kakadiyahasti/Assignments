/*In `society_energy_db`, create `meter_readings_big` (reading_id primary key, flat_no, reading_date DATE, 
units_kwh INT) and fill it with 100,000 rows using a recursive CTE inside an INSERT, in `society_indexing.sql`. 
Use 200 flats (wings A to D, numbers 101 to 150) and dates spread over 2024 and 2025. Hint: Run `SET SESSION 
cte_max_recursion_depth = 100000;` first, use `INSERT INTO t WITH RECURSIVE ... SELECT ...`, and build flat_no 
from `MOD(n,200) DIV 50` and `101 + MOD(n,50)`.*/

-- society_indexing.sql

USE society_energy_db;

-- 1. Create the large meter_readings_big table
DROP TABLE IF EXISTS meter_readings_big;
CREATE TABLE meter_readings_big (
    reading_id INT PRIMARY KEY,
    flat_no VARCHAR(10) NOT NULL,
    reading_date DATE NOT NULL,
    units_kwh INT NOT NULL
);

-- 2. Allow recursive CTEs up to 100,000 iterations in this session
SET SESSION cte_max_recursion_depth = 100000;

-- 3. Populate 100,000 rows using a recursive CTE inside INSERT
INSERT INTO meter_readings_big (reading_id, flat_no, reading_date, units_kwh)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM seq
    WHERE n < 100000
)
SELECT
    n AS reading_id,
    CONCAT(
        ELT(MOD(n, 200) DIV 50 + 1, 'A', 'B', 'C', 'D'),
        '-',
        101 + MOD(n, 50)
    ) AS flat_no,
    DATE_ADD('2024-01-01', INTERVAL MOD(n, 731) DAY) AS reading_date,
    90 + MOD(n * 37, 361) AS units_kwh
FROM seq;

-- 4. Quick sanity checks
SELECT COUNT(*) AS total_rows FROM meter_readings_big;
SELECT MIN(reading_date) AS min_date, MAX(reading_date) AS max_date FROM meter_readings_big;
SELECT COUNT(DISTINCT flat_no) AS distinct_flats FROM meter_readings_big;

/*Write the lookup query `SELECT * FROM meter_readings_big WHERE flat_no = 'B-107';` in `society_indexing.sql`, 
run EXPLAIN on it before any index exists, and add a comment with the `type`, `key` and `rows` values you see. 
The comment must show a full table scan with about 100,000 rows.*/

EXPLAIN
SELECT *
FROM meter_readings_big
WHERE flat_no = 'B-107';

/*Create an index `idx_flat_no` on flat_no in `society_indexing.sql`, run EXPLAIN on the same lookup query again, 
and add a comment with the new `type`, `key` and `rows`. The scanned rows must drop from about 100,000 to about 500. 
Hint: Use `CREATE INDEX idx_flat_no ON meter_readings_big (flat_no);`.*/

CREATE INDEX idx_flat_no ON meter_readings_big (flat_no);

EXPLAIN
SELECT *
FROM meter_readings_big
WHERE flat_no = 'B-107';

/*Finish `society_indexing.sql` with two queries for October 2025 readings: one using `WHERE YEAR(reading_date) 
= 2025 AND MONTH(reading_date) = 10`, and one using `reading_date >= '2025-10-01' AND reading_date < '2025-11-01'` 
after you create `idx_reading_date`. Run EXPLAIN on both and add a comment with the `rows` and `key` of each. 
Check that only the second query uses the index.*/

-- 8. Create an index on reading_date
CREATE INDEX idx_reading_date ON meter_readings_big (reading_date);

-- 9. Non-sargable query (wrapping the indexed column in YEAR() and MONTH())
-- Expected EXPLAIN values: type = ALL, key = NULL, rows = ~100000 (index cannot be used; full table scan)
EXPLAIN
SELECT *
FROM meter_readings_big
WHERE YEAR(reading_date) = 2025
  AND MONTH(reading_date) = 10;

-- 10. Sargable range query (direct comparison on the indexed column)
-- Expected EXPLAIN values: type = range, key = idx_reading_date, rows = ~4240 (uses index range scan for 31 days in Oct 2025)
EXPLAIN
SELECT *
FROM meter_readings_big
WHERE reading_date >= '2025-10-01'
  AND reading_date < '2025-11-01';
  
  