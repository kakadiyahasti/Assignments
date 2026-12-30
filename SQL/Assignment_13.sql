/*create a database `upi_payments_db` and a table `payments` (payment_id primary key, 
sender_handle, merchant_category, amount_inr, paid_on DATE) in `upi_windows.sql`. 
Insert 24 fictional UPI-style payments from 6 invented handles such as 'asha@fictbank', 
in 4 categories, with amounts from 20 to 4,000, dates in October 2026, and two payments 
in one category having exactly the same amount.*/


-- Create Database
CREATE DATABASE upi_payments_db;

USE upi_payments_db;

-- Create Payments Table
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    sender_handle VARCHAR(100),
    merchant_category VARCHAR(50),
    amount_inr DECIMAL(10,2),
    paid_on DATE
);

-- Insert 24 Fictional UPI Payments
-- 6 fictional UPI handles
-- 4 merchant categories
-- Dates in October 2026

INSERT INTO payments VALUES
(1, 'asha@fictbank', 'Food', 250.00, '2026-10-01'),
(2, 'rahul@fictbank', 'Shopping', 1200.00, '2026-10-02'),
(3, 'neha@fictbank', 'Travel', 800.00, '2026-10-03'),
(4, 'amit@fictbank', 'Bills', 1500.00, '2026-10-04'),

(5, 'priya@fictbank', 'Food', 350.00, '2026-10-05'),
(6, 'karan@fictbank', 'Shopping', 2500.00, '2026-10-06'),
(7, 'asha@fictbank', 'Travel', 1200.00, '2026-10-07'),
(8, 'rahul@fictbank', 'Bills', 2000.00, '2026-10-08'),

(9, 'neha@fictbank', 'Food', 500.00, '2026-10-09'),
(10, 'amit@fictbank', 'Shopping', 1800.00, '2026-10-10'),
(11, 'priya@fictbank', 'Travel', 950.00, '2026-10-11'),
(12, 'karan@fictbank', 'Bills', 3000.00, '2026-10-12'),

(13, 'asha@fictbank', 'Food', 250.00, '2026-10-13'),
(14, 'rahul@fictbank', 'Shopping', 4000.00, '2026-10-14'),
(15, 'neha@fictbank', 'Travel', 1500.00, '2026-10-15'),
(16, 'amit@fictbank', 'Bills', 750.00, '2026-10-16'),

(17, 'priya@fictbank', 'Food', 120.00, '2026-10-17'),
(18, 'karan@fictbank', 'Shopping', 900.00, '2026-10-18'),
(19, 'asha@fictbank', 'Travel', 2000.00, '2026-10-19'),
(20, 'rahul@fictbank', 'Bills', 400.00, '2026-10-20'),

(21, 'neha@fictbank', 'Food', 180.00, '2026-10-21'),
(22, 'amit@fictbank', 'Shopping', 2200.00, '2026-10-22'),
(23, 'priya@fictbank', 'Travel', 300.00, '2026-10-23'),
(24, 'karan@fictbank', 'Bills', 3500.00, '2026-10-24');

-- Display All Payments
SELECT * FROM payments;

/*Write a query in `upi_windows.sql` that returns every payment with `overall_avg` 
(AVG(amount_inr) OVER ()) and `diff_from_avg`, both rounded to 2 decimals. 
The result must keep all 24 rows. Hint: A window function does not collapse rows like 
GROUP BY does.*/


-- Display every payment with overall average and difference from average

SELECT
    payment_id,
    sender_handle,
    merchant_category,
    amount_inr,
    paid_on,

    ROUND(AVG(amount_inr) OVER (), 2) AS overall_avg,

    ROUND(
        amount_inr - AVG(amount_inr) OVER (),
        2
    ) AS diff_from_avg

FROM payments
ORDER BY payment_id;

/*Write a query that uses AVG and SUM with `PARTITION BY merchant_category` to show each 
payment, its category average, its category total and its percentage share of the category 
total. Add it to `upi_windows.sql`. The result must keep 24 rows. 
Constraint: Do not use GROUP BY or a subquery.*/

SELECT
    payment_id,
    sender_handle,
    merchant_category,
    amount_inr,
    paid_on,

    ROUND(AVG(amount_inr) OVER (
        PARTITION BY merchant_category
    ), 2) AS category_avg,

    SUM(amount_inr) OVER (
        PARTITION BY merchant_category
    ) AS category_total,

    ROUND(
        amount_inr * 100.0 /
        SUM(amount_inr) OVER (
            PARTITION BY merchant_category
        ),
        2
    ) AS category_share_pct

FROM payments
ORDER BY merchant_category, payment_id;

/*Finish `upi_windows.sql` with a running total query per sender_handle, using 
`SUM(amount_inr) OVER (PARTITION BY sender_handle ORDER BY paid_on, payment_id)`, 
returning sender_handle, paid_on, amount_inr and `running_total_inr`. 
Check that each sender's last running total equals that sender's total spend.*/

SELECT
    sender_handle,
    paid_on,
    amount_inr,
    SUM(amount_inr) OVER (
        PARTITION BY sender_handle
        ORDER BY paid_on, payment_id
    ) AS running_total_inr
FROM payments
ORDER BY sender_handle, paid_on, payment_id;


WITH sender_running_totals AS (
    SELECT
        sender_handle,
        paid_on,
        payment_id,
        SUM(amount_inr) OVER (
            PARTITION BY sender_handle
            ORDER BY paid_on, payment_id
        ) AS running_total_inr,
        ROW_NUMBER() OVER (
            PARTITION BY sender_handle
            ORDER BY paid_on DESC, payment_id DESC
        ) AS rn
    FROM payments
)
SELECT
    sender_handle,
    running_total_inr AS final_running_total,
    (SELECT SUM(p.amount_inr)
     FROM payments AS p
     WHERE p.sender_handle = srt.sender_handle) AS total_spend,
    CASE
        WHEN running_total_inr = (
            SELECT SUM(p.amount_inr)
            FROM payments AS p
            WHERE p.sender_handle = srt.sender_handle
        ) THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS verification
FROM sender_running_totals AS srt
WHERE rn = 1
ORDER BY sender_handle;