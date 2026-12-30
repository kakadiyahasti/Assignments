/*Create a database `two_wheeler_db` and a table `listings` (listing_id primary key, brand, model, year, kms_driven, 
price_inr, city) in `two_wheeler_subqueries.sql`. Insert 20 used two-wheeler listings with 4 fictional brand names 
you invent, years 2016 to 2024, prices from 20,000 to 150,000 and 5 cities. Make the cheapest listing share its brand 
and year with at least one other listing.
*/

create database two_wheeler_db;
use two_wheeler_db;

CREATE TABLE listings (
    listing_id INT PRIMARY KEY,
    brand VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    
    year INT NOT NULL,
    kms_driven INT NOT NULL,
    price_inr INT NOT NULL,
    city VARCHAR(50) NOT NULL
);

INSERT INTO listings (listing_id, brand, model, year, kms_driven, price_inr, city) VALUES
(1,  'Veloce',    'Sprint 110',    2016, 48500,  20000, 'Surat'),
(2,  'Veloce',    'Glide 125',     2016, 41200,  28500, 'Ahmedabad'),
(3,  'Zephyr',    'Breeze 100',    2017, 39000,  26000, 'Pune'),
(4,  'AstraMoto', 'Comet 150',     2017, 34500,  42000, 'Mumbai'),
(5,  'Kinetix',   'Spark 110',     2018, 31000,  32500, 'Vadodara'),
(6,  'Veloce',    'Strada 150',    2018, 29400,  54000, 'Surat'),
(7,  'Zephyr',    'Pulse 125',     2019, 27800,  48000, 'Ahmedabad'),
(8,  'AstraMoto', 'Nova 160',      2019, 24100,  68000, 'Pune'),
(9,  'Kinetix',   'Volt 125',      2020, 22000,  52000, 'Mumbai'),
(10, 'Veloce',    'Metro 125',     2020, 19500,  61500, 'Vadodara'),
(11, 'Zephyr',    'Aero 150',      2021, 18200,  74000, 'Surat'),
(12, 'AstraMoto', 'Orbit 200',     2021, 16800,  96000, 'Ahmedabad'),
(13, 'Kinetix',   'Blaze 150',     2021, 15400,  79500, 'Pune'),
(14, 'Veloce',    'Vortex 200',    2022, 14100, 108000, 'Mumbai'),
(15, 'Zephyr',    'Drift 160',     2022, 12900,  88000, 'Vadodara'),
(16, 'AstraMoto', 'Apex 250',      2023,  9800, 134000, 'Surat'),
(17, 'Kinetix',   'Flux 160',      2023, 10500,  94500, 'Ahmedabad'),
(18, 'Veloce',    'ApexR 220',     2023,  8400, 126000, 'Pune'),
(19, 'Zephyr',    'Horizon 250',   2024,  4200, 150000, 'Mumbai'),
(20, 'AstraMoto', 'Stellar 200',   2024,  5600, 118500, 'Vadodara');

select  * from listings;

-- Listings priced above the overall average price, with gap from average
SELECT
    listing_id,
    brand,
    model,
    year,
    kms_driven,
    price_inr,
    city,
    price_inr - (SELECT AVG(price_inr) FROM listings) AS gap_from_avg_inr
FROM listings
WHERE price_inr > (SELECT AVG(price_inr) FROM listings)
ORDER BY gap_from_avg_inr DESC;

/* Write a query that finds all listings with the same brand and year as the cheapest listing, using a row 
subquery such as `WHERE (brand, year) = (SELECT ...)`. Add it to `two_wheeler_subqueries.sql`. The result must 
have at least 2 rows. 
Hint: The inner query needs `ORDER BY price_inr LIMIT 1`.*/

-- Listings sharing the same brand and year as the cheapest listing
SELECT
    listing_id,
    brand,
    model,
    year,
    kms_driven,
    price_inr,
    city
FROM listings
WHERE (brand, year) = (
    SELECT brand, year
    FROM listings
    ORDER BY price_inr ASC, listing_id ASC
    LIMIT 1
)
ORDER BY price_inr ASC, listing_id ASC;

/*Finish `two_wheeler_subqueries.sql` with a query that uses a derived table in FROM to compute the average 
price per brand (rounded) and returns only brands whose average is above the overall average price. Give the 
derived table an alias. Run the whole file and confirm at least 1 brand is returned.
*/

-- Brands whose rounded average price is above the overall average price
SELECT
    brand_averages.brand,
    brand_averages.avg_price_inr
FROM (
    SELECT
        brand,
        ROUND(AVG(price_inr), 2) AS avg_price_inr
    FROM listings
    GROUP BY brand
) AS brand_averages
WHERE brand_averages.avg_price_inr > (
    SELECT AVG(price_inr)
    FROM listings
)
ORDER BY brand_averages.avg_price_inr DESC;

