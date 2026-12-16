-- Create a database named `kirana_store_db` in MySQL and a table `products` with 
-- product_id (INT, primary key), product_name, category, unit_price_inr (DECIMAL(8,2)) 
-- and stock_qty (INT). Insert 12 products for a fictional kirana shop you name, in four categories
-- (Pulses, Grains, Oils, Snacks), with prices from 20 to 650, at least 3 priced above 150, and at 
-- least 4 with stock below 20. Save the statements in `kirana_setup.sql`. Hint: One INSERT can hold 
-- many rows: `INSERT INTO products VALUES (...), (...);`


drop database if exists kirana_store_db;
create database kirana_store_db;
use kirana_store_db;

drop table if exists products;
create table products(
		product_id int primary key,
        product_name varchar(50),
        category varchar(50),
        unit_price_inr decimal(8,2),
        stock_qty int );
        
INSERT INTO products (product_id, product_name, category, unit_price_inr, stock_qty) VALUES
(1, 'Toor Dal (1kg)', 'Pulses', 140.00, 15),
(2, 'Moong Dal (1kg)', 'Pulses', 120.00, 25),
(3, 'Chana Dal (1kg)', 'Pulses', 90.00, 12),
(4, 'Basmati Rice (5kg)', 'Grains', 550.00, 8),
(5, 'Wheat Flour (10kg)', 'Grains', 380.00, 18),
(6, 'Poha (1kg)', 'Grains', 45.00, 50),
(7, 'Mustard Oil (1L)', 'Oils', 160.00, 10),
(8, 'Sunflower Oil (1L)', 'Oils', 145.00, 30),
(9, 'Groundnut Oil (1L)', 'Oils', 190.00, 22),
(10, 'Aloo Bhujia (400g)', 'Snacks', 85.00, 60),
(11, 'Moong Dal Namkeen (400g)', 'Snacks', 95.00, 14),
(12, 'Mixed Fruit Biscuits (Pack)', 'Snacks', 35.00, 40);


-- Add a table `sales` to `kirana_store_db` with sale_id (INT, AUTO_INCREMENT, primary key), 
-- product_id (INT), quantity (INT) and sale_date (DATE), and insert 15 sales rows for 1 to 5 
-- October 2026, with quantity from 1 to 10, at least 3 rows on 2026-10-02 and every product_id 
-- taken from your `products` table. Append the statements to `kirana_setup.sql` and run 
-- `SELECT * FROM sales;` to confirm 15 rows.

drop table if exists sales;
create table sales(
			sales_id int auto_increment primary key,
            product_id int,
            quantity int,
            sale_date date);
            
INSERT INTO sales (product_id, quantity, sale_date) VALUES
(1, 2, '2026-10-01'),
(6, 5, '2026-10-01'),
(10, 4, '2026-10-01'),
(2, 3, '2026-10-02'),
(4, 1, '2026-10-02'),
(7, 2, '2026-10-02'),
(12, 8, '2026-10-02'),
(3, 4, '2026-10-03'),
(8, 3, '2026-10-03'),
(11, 6, '2026-10-03'),
(5, 2, '2026-10-04'),
(9, 1, '2026-10-04'),
(1, 3, '2026-10-05'),
(6, 10, '2026-10-05'),
(10, 5, '2026-10-05');

select * from sales;
select * from products;

show tables;

describe products;
describe sales;

