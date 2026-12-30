/*Build a file `recharge_usage.csv` of 200 fictional prepaid subscribers in Excel (use RANDBETWEEN, then paste as 
values) with subscriber_id (S0001 to S0200), circle (Gujarat, Maharashtra, Rajasthan, MP), plan_inr (149, 239, 299, 
479 or 719), data_gb_used (0.5 to 60), recharge_date (2026-07-01 to 2026-10-31, as yyyy-mm-dd) and churned (0 or 1). 
Load it into table `subscribers` in database `recharge_usage_db` with `recharge_load.sql` and confirm COUNT(*) is 200. 
Hint: Use Workbench's Table Data Import Wizard if `LOAD DATA LOCAL INFILE` is blocked.*/

-- recharge_load.sql

CREATE DATABASE IF NOT EXISTS recharge_usage_db;
USE recharge_usage_db;

DROP TABLE IF EXISTS subscribers;
CREATE TABLE subscribers (
    subscriber_id VARCHAR(10) PRIMARY KEY,
    circle VARCHAR(20) NOT NULL,
    plan_inr INT NOT NULL,
    data_gb_used DECIMAL(4,1) NOT NULL,
    recharge_date DATE NOT NULL,
    churned TINYINT(1) NOT NULL CHECK (churned IN (0, 1))
);

-- Load 200 rows from CSV (requires client/server LOCAL INFILE enabled)
LOAD DATA LOCAL INFILE 'recharge_usage.csv'
INTO TABLE subscribers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(subscriber_id, circle, plan_inr, data_gb_used, recharge_date, churned);

-- Confirm 200 rows were loaded
SELECT COUNT(*) AS total_subscribers FROM subscribers;

/*Write a query in `recharge_export.sql` returning circle, plan_inr, number of subscribers and average data_gb_used 
(rounded to 1 decimal), grouped by circle and plan, and export the result grid as `circle_plan_summary.csv`. 
The CSV must open in Excel with a header row and one row per circle-plan pair*/

SELECT
    circle,
    plan_inr,
    COUNT(*) AS subscriber_count,
    ROUND(AVG(data_gb_used), 1) AS avg_data_gb_used
FROM subscribers
GROUP BY circle, plan_inr
ORDER BY circle, plan_inr
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/circle_plan_summary.csv'
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n';

/*Connect Excel to `recharge_usage_db` through Data > Get Data > From Database > From MySQL Database, load the 
`subscribers` table, and build a PivotTable showing the average data_gb_used by circle. Save it as 
`recharge_excel_pivot.xlsx`. Hint: Excel needs the MySQL Connector/NET driver installed first, as shown in class.*/

/*Connect Power BI Desktop (free version) to `recharge_usage_db`, load `subscribers`, and build one clustered 
column chart of subscriber count by circle. Save it as `recharge_connect.pbix`. Use Import mode and do not publish 
to the Power BI service. Hint: Choose Get Data > MySQL database, with server `localhost`.*/

