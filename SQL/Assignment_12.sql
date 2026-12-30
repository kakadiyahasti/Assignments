/*In `two_wheeler_db`, create `yearly_resales` (sale_year, brand, units_sold) with 21 rows, 3 fictional brands for 
each year from 2019 to 2025, and units from 40 to 400. Save it in `two_wheeler_cte.sql`, together with a query that 
uses a WITH clause named `yearly_totals` to return total units_sold per year, sorted by year.*/

USE two_wheeler_db;

DROP TABLE IF EXISTS yearly_resales;

CREATE TABLE yearly_resales (
    sale_year INT NOT NULL,
    brand VARCHAR(50) NOT NULL,
    units_sold INT NOT NULL,
    PRIMARY KEY (sale_year, brand)
);

INSERT INTO yearly_resales (sale_year, brand, units_sold) VALUES
(2019, 'Veloce',  85),
(2019, 'Zephyr',  64),
(2019, 'Kinetix', 48),
(2020, 'Veloce',  92),
(2020, 'Zephyr',  71),
(2020, 'Kinetix', 55),
(2021, 'Veloce',  138),
(2021, 'Zephyr',  104),
(2021, 'Kinetix', 82),
(2022, 'Veloce',  195),
(2022, 'Zephyr',  152),
(2022, 'Kinetix', 118),
(2023, 'Veloce',  260),
(2023, 'Zephyr',  210),
(2023, 'Kinetix', 165),
(2024, 'Veloce',  330),
(2024, 'Zephyr',  275),
(2024, 'Kinetix', 224),
(2025, 'Veloce',  395),
(2025, 'Zephyr',  340),
(2025, 'Kinetix', 288);

-- Total units sold per year using a CTE
WITH yearly_totals AS (
    SELECT
        sale_year,
        SUM(units_sold) AS total_units_sold
    FROM yearly_resales
    GROUP BY sale_year
)
SELECT
    sale_year,
    total_units_sold
FROM yearly_totals
ORDER BY sale_year ASC;

/*Write a CTE-based query that uses the CTE `yearly_totals` twice, joining it to itself on `cur.sale_year = 
prev.sale_year + 1`, to return each year's units, the previous year's units and `yoy_growth_pct` rounded to 1 
decimal. Add it to `two_wheeler_cte.sql`. The result must have 6 rows.
*/

-- Year-over-year units and percentage growth using a self-joined CTE
WITH yearly_totals AS (
    SELECT
        sale_year,
        SUM(units_sold) AS total_units_sold
    FROM yearly_resales
    GROUP BY sale_year
)
SELECT
    cur.sale_year,
    cur.total_units_sold AS units_sold,
    prev.total_units_sold AS prev_year_units_sold,
    ROUND(
        ((cur.total_units_sold - prev.total_units_sold) / prev.total_units_sold) * 100,
        1
    ) AS yoy_growth_pct
FROM yearly_totals AS cur
JOIN yearly_totals AS prev
    ON cur.sale_year = prev.sale_year + 1
ORDER BY cur.sale_year ASC;


/*Write a query with two CTEs, `brand_totals` (total units per brand) and `top_brand` (the brand with the most 
units, using ORDER BY and LIMIT 1), and join them to show the top brand and its share of all units as a percentage. 
Add it to `two_wheeler_cte.sql`.
*/

-- Top-selling brand and its percentage share of all units sold
WITH brand_totals AS (
    SELECT
        brand,
        SUM(units_sold) AS total_units
    FROM yearly_resales
    GROUP BY brand
),
top_brand AS (
    SELECT
        brand,
        total_units
    FROM brand_totals
    ORDER BY total_units DESC, brand ASC
    LIMIT 1
)
SELECT
    tb.brand,
    tb.total_units,
    ROUND(
        (tb.total_units / (SELECT SUM(total_units) FROM brand_totals)) * 100,
        2
    ) AS share_pct
FROM top_brand AS tb
JOIN brand_totals AS bt
    ON tb.brand = bt.brand;
    
/*Finish `two_wheeler_cte.sql` with a recursive CTE that builds a depreciation table for a bike priced at 80,000 
rupees losing 12% value every year for 6 years, returning age_years and value_inr. The result must have 7 rows, 
starting at 80000.00. Hint: Use `CAST(80000 AS DECIMAL(10,2))` in the anchor row so decimals stay exact.
*/

-- Recursive CTE depreciation schedule: 80,000 INR losing 12% per year for 6 years
WITH RECURSIVE depreciation_schedule AS (
    SELECT
        0 AS age_years,
        CAST(80000 AS DECIMAL(10,2)) AS value_inr
    UNION ALL
    SELECT
        age_years + 1,
        ROUND(value_inr * 0.88, 2)
    FROM depreciation_schedule
    WHERE age_years < 6
)
SELECT
    age_years,
    value_inr
FROM depreciation_schedule
ORDER BY age_years ASC;
