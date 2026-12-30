/*Create a database `society_energy_db` and a table `meter_readings` (reading_id primary key, flat_no, wing, 
reading_date DATE, units_kwh INT, rate_per_unit DECIMAL(4,2)) in `society_views.sql`. Insert 36 rows for 12 
flats in wings A, B and C of a fictional housing society, with one reading each in July, August and September 
2026, units from 90 to 450 and rates of 5.50 to 7.50.*/


-- 1. Create and select the database
CREATE DATABASE IF NOT EXISTS society_energy_db;
USE society_energy_db;

-- 2. Create the meter_readings table
DROP TABLE IF EXISTS meter_readings;
CREATE TABLE meter_readings (
    reading_id INT PRIMARY KEY,
    flat_no VARCHAR(10) NOT NULL,
    wing CHAR(1) NOT NULL,
    reading_date DATE NOT NULL,
    units_kwh INT NOT NULL,
    rate_per_unit DECIMAL(4,2) NOT NULL
);

-- 3. Insert 36 rows (12 flats x 3 months: July, August, September 2026)
INSERT INTO meter_readings (reading_id, flat_no, wing, reading_date, units_kwh, rate_per_unit) VALUES
-- Wing A (4 flats: A-101 to A-202)
(1,  'A-101', 'A', '2026-07-05', 145, 5.50),
(2,  'A-101', 'A', '2026-08-05', 160, 5.75),
(3,  'A-101', 'A', '2026-09-05', 152, 5.75),

(4,  'A-102', 'A', '2026-07-05', 220, 6.25),
(5,  'A-102', 'A', '2026-08-05', 245, 6.50),
(6,  'A-102', 'A', '2026-09-05', 210, 6.25),

(7,  'A-201', 'A', '2026-07-06', 310, 7.00),
(8,  'A-201', 'A', '2026-08-06', 340, 7.25),
(9,  'A-201', 'A', '2026-09-06', 295, 6.80),

(10, 'A-202', 'A', '2026-07-06', 95,  5.50),
(11, 'A-202', 'A', '2026-08-06', 110, 5.50),
(12, 'A-202', 'A', '2026-09-06', 105, 5.50),

-- Wing B (4 flats: B-101 to B-202)
(13, 'B-101', 'B', '2026-07-07', 180, 6.00),
(14, 'B-101', 'B', '2026-08-07', 195, 6.00),
(15, 'B-101', 'B', '2026-09-07', 175, 5.90),

(16, 'B-102', 'B', '2026-07-07', 410, 7.50),
(17, 'B-102', 'B', '2026-08-07', 445, 7.50),
(18, 'B-102', 'B', '2026-09-07', 390, 7.25),

(19, 'B-201', 'B', '2026-07-08', 260, 6.50),
(20, 'B-201', 'B', '2026-08-08', 275, 6.75),
(21, 'B-201', 'B', '2026-09-08', 250, 6.50),

(22, 'B-202', 'B', '2026-07-08', 130, 5.60),
(23, 'B-202', 'B', '2026-08-08', 142, 5.65),
(24, 'B-202', 'B', '2026-09-08', 128, 5.60),

-- Wing C (4 flats: C-101 to C-202)
(25, 'C-101', 'C', '2026-07-09', 360, 7.10),
(26, 'C-101', 'C', '2026-08-09', 385, 7.30),
(27, 'C-101', 'C', '2026-09-09', 345, 7.00),

(28, 'C-102', 'C', '2026-07-09', 90,  5.50),
(29, 'C-102', 'C', '2026-08-09', 102, 5.50),
(30, 'C-102', 'C', '2026-09-09', 98,  5.50),

(31, 'C-201', 'C', '2026-07-10', 205, 6.15),
(32, 'C-201', 'C', '2026-08-10', 230, 6.40),
(33, 'C-201', 'C', '2026-09-10', 215, 6.20),

(34, 'C-202', 'C', '2026-07-10', 425, 7.45),
(35, 'C-202', 'C', '2026-08-10', 450, 7.50),
(36, 'C-202', 'C', '2026-09-10', 405, 7.40);

/*Create a view `v_monthly_flat_bill` in `society_views.sql` that returns flat_no, wing, `bill_month` (using MONTH), 
units_kwh and `bill_amount_inr` (units multiplied by rate, rounded to 2 decimals). Then run `SELECT * FROM 
v_monthly_flat_bill;` to confirm 36 rows. Hint: Use `CREATE OR REPLACE VIEW` so the file can be re-run.
*/

-- 4. Create or replace the monthly flat bill view
CREATE OR REPLACE VIEW v_monthly_flat_bill AS
SELECT
    flat_no,
    wing,
    MONTH(reading_date) AS bill_month,
    units_kwh,
    ROUND(units_kwh * rate_per_unit, 2) AS bill_amount_inr
FROM meter_readings;

-- 5. Confirm the view returns 36 rows
SELECT * FROM v_monthly_flat_bill;

/*Create a simple view `v_wing_a_readings` showing the columns of `meter_readings` for wing A only, then run an 
UPDATE through the view to correct one flat's units_kwh, and check the change in the base table. Add it to 
`society_views.sql`. Hint: Views with GROUP BY or aggregates cannot be updated.*/

-- 6. Create an updatable view for Wing A readings only
CREATE OR REPLACE VIEW v_wing_a_readings AS
SELECT
    reading_id,
    flat_no,
    wing,
    reading_date,
    units_kwh,
    rate_per_unit
FROM meter_readings
WHERE wing = 'A';

-- 7. Update one flat's units_kwh through the view (e.g., A-101 in July, reading_id = 1: 145 -> 150)
UPDATE v_wing_a_readings
SET units_kwh = 150
WHERE reading_id = 1;

-- 8. Verify the change is reflected in the base table
SELECT * FROM meter_readings
WHERE reading_id = 1;


/*Finish `society_views.sql` with a dashboard view `v_wing_summary` returning wing, total units and average bill 
per wing using GROUP BY, then add a commented-out UPDATE on it that fails, with the MySQL error code as a comment. 
Run the file from a clean database and confirm all three views exist with `SHOW FULL TABLES WHERE Table_type = 
'VIEW';`.*/

-- 9. Create or replace the wing summary dashboard view
CREATE OR REPLACE VIEW v_wing_summary AS
SELECT
    wing,
    SUM(units_kwh) AS total_units_kwh,
    ROUND(AVG(units_kwh * rate_per_unit), 2) AS avg_bill_inr
FROM meter_readings
GROUP BY wing;

-- 10. Attempted UPDATE on an aggregated view (fails in MySQL)
-- Error: 1288 (HY000) - The target table v_wing_summary of the UPDATE is not updatable
-- UPDATE v_wing_summary
-- SET total_units_kwh = 3000
-- WHERE wing = 'A';

-- 11. Confirm all three views exist in society_energy_db
SHOW FULL TABLES WHERE Table_type = 'VIEW';

