/*Create a notebook `recharge_python.ipynb` that connects to `recharge_usage_db` using the method taught in class and 
loads `SELECT circle, plan_inr, data_gb_used, churned FROM subscribers` into a DataFrame named `df` with `pd.read_sql()`. 
Print `df.shape` (it must match the MySQL row count, 220 if you finished the last session) and `df.head()`. Hint: Close 
the connection when finished.*/
-- recharge_setup.sql

CREATE DATABASE IF NOT EXISTS recharge_usage_db;
USE recharge_usage_db;

DROP TABLE IF EXISTS subscribers;

CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY AUTO_INCREMENT,
    circle VARCHAR(50) NOT NULL,
    plan_inr INT NOT NULL,
    data_gb_used DECIMAL(6,2) NOT NULL,
    churned TINYINT(1) NOT NULL DEFAULT 0
);

INSERT INTO subscribers (circle, plan_inr, data_gb_used, churned) VALUES
('Gujarat',     299,  42.50, 0),
('Gujarat',     599,  88.20, 0),
('Maharashtra', 399,  51.00, 1),
('Maharashtra', 799, 120.40, 0),
('Delhi',       249,  28.75, 1),
('Delhi',       699,  96.10, 0),
('Karnataka',   499,  74.30, 0),
('Rajasthan',   199,  19.80, 1);

-- Quick verification queries
SELECT COUNT(*) AS total_rows FROM subscribers;
SELECT circle, plan_inr, data_gb_used, churned FROM subscribers LIMIT 5;

/*In `recharge_python.ipynb`, load the SQL magic extension and write a `%%sql` cell that returns churned subscribers 
per circle, then convert that result to a DataFrame named `churn_by_circle`. Print it. It must have one row per 
circle. Hint: The `%%sql` result has a `.DataFrame()` method*/

SELECT
    circle,
    ROUND(AVG(churned) * 100, 1) AS churn_rate_pct
FROM subscribers
GROUP BY circle
ORDER BY churn_rate_pct DESC, circle ASC;


SELECT
    MONTH(recharge_date) AS recharge_month,
    COUNT(*) AS recharge_count
FROM subscribers
WHERE recharge_date IS NOT NULL
GROUP BY MONTH(recharge_date)
ORDER BY recharge_month ASC;

ALTER TABLE subscribers
ADD COLUMN recharge_date DATE NULL;

-- Example backfill if your class didn't supply dates
UPDATE subscribers
SET recharge_date = DATE_ADD('2026-01-01', INTERVAL (subscriber_id % 12) MONTH)
WHERE recharge_date IS NULL;

USE recharge_usage_db;
SHOW TABLES;
DESCRIBE subscribers;

SELECT
    MONTH(recharge_date) AS recharge_month,
    COUNT(*) AS recharge_count
FROM recharges
WHERE recharge_date IS NOT NULL
GROUP BY MONTH(recharge_date)
ORDER BY recharge_month ASC;

ALTER TABLE subscribers
ADD COLUMN recharge_date DATE NULL;

UPDATE subscribers
SET recharge_date = DATE_ADD('2026-01-01', INTERVAL (subscriber_id % 12) MONTH)
WHERE recharge_date IS NULL;

/*Write a SQL query that returns churn rate per circle (as a percentage, rounded to 1 decimal) into a DataFrame, plot it as a bar chart 
with a title and axis labels, and save it as `churn_by_circle.png`. Add it to `recharge_python.ipynb`. Hint: Call `plt.savefig()` 
before `plt.show()`, or the file can be blank.*/


/*Finish `recharge_python.ipynb` with a second chart: a SQL query using MONTH(recharge_date) to count recharges per month, loaded with 
`pd.read_sql()` and plotted as a line chart saved as `recharges_by_month.png`. Run Restart & Run All, confirm both charts are visible, 
and submit. Constraint: Use SQL for all aggregation, and use pandas only to load and plot.*/