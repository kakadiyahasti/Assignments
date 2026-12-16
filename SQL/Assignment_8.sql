-- Create a database `tiffin_service_db` with tables `customers` (customer_id primary key, customer_name, 
-- area, plan_type) and `orders` (order_id primary key, customer_id foreign key to customers, order_date, meal_type, 
-- amount_inr) in `tiffin_joins.sql`. Insert 8 fictional customers and 20 orders placed by only 6 of them, with 
-- amounts from 60 to 180. 
-- Hint: Create `customers` first and use `FOREIGN KEY (customer_id) REFERENCES customers(customer_id)`.

create database if not exists tiffin_service_db;
use tiffin_service_db;

create table customers(
		customer_id int primary key,
        customer_name varchar(50) not null,
        area varchar(50) not null,
        plan_type varchar(50) not null);
        
INSERT INTO customers (customer_id, customer_name, area, plan_type) VALUES
    (1, 'Aarav Patel', 'Adajan', 'Monthly'),
    (2, 'Meera Shah', 'Vesu', 'Weekly'),
    (3, 'Rohan Desai', 'Athwa', 'Pay-Per-Meal'),
    (4, 'Priya Nair', 'Piplod', 'Monthly'),
    (5, 'Kabir Joshi', 'Nanpura', 'Weekly'),
    (6, 'Ananya Mehta', 'Pal', 'Monthly'),
    (7, 'Siddharth Rao', 'Althan', 'Pay-Per-Meal'),
    (8, 'Neha Kapoor', 'Rander', 'Weekly');
    
create table orders(
				order_id int primary key,
                customer_id int not null,
                order_date date not null,
                meal_type varchar(50) not null,
                amount_inr int not null check(amount_inr between 60 and 180),
                constraint fk_orders_customers
					foreign key orders(customer_id) references customers(customer_id)
			);
            
INSERT INTO orders (order_id, customer_id, order_date, meal_type, amount_inr) VALUES
    (101, 1, '2026-12-01', 'Lunch', 120),
    (102, 1, '2026-12-02', 'Dinner', 130),
    (103, 1, '2026-12-03', 'Lunch', 120),
    (104, 1, '2026-12-04', 'Dinner', 140),
    (105, 2, '2026-12-01', 'Lunch', 110),
    (106, 2, '2026-12-03', 'Dinner', 125),
    (107, 2, '2026-12-05', 'Lunch', 115),
    (108, 3, '2026-12-02', 'Lunch', 90),
    (109, 3, '2026-12-06', 'Dinner', 150),
    (110, 3, '2026-12-09', 'Lunch', 85),
    (111, 4, '2026-12-01', 'Lunch', 160),
    (112, 4, '2026-12-02', 'Dinner', 175),
    (113, 4, '2026-12-04', 'Lunch', 160),
    (114, 4, '2026-12-07', 'Dinner', 180),
    (115, 5, '2026-12-03', 'Lunch', 95),
    (116, 5, '2026-12-06', 'Dinner', 105),
    (117, 5, '2026-12-08', 'Lunch', 100),
    (118, 6, '2026-12-05', 'Lunch', 60),
    (119, 6, '2026-12-07', 'Dinner', 145),
    (120, 6, '2026-12-10', 'Lunch', 75);
    
select * from customers;

select * from orders;

-- Write an INNER JOIN in `tiffin_joins.sql` that returns customer_name, area, order_date, meal_type and 
-- amount_inr for every order, joined on customer_id with table aliases `c` and `o`. The result must have 
-- exactly 20 rows and no customer who has no orders.

select
	c.customer_name,
    c.area,
    o.order_date,
    o.meal_type,
    o.amount_inr
from customers as c
inner join orders as o
on c.customer_id = o.customer_id;

-- Write a LEFT JOIN from `customers` to `orders` that returns the customers who have never placed an order, 
-- with their customer_name and area. The result must have exactly 2 rows. Add it to `tiffin_joins.sql`. 
-- Hint: Unmatched rows have NULL on the right side, so filter with `WHERE o.order_id IS NULL`.

select 
	c.customer_name,
    c.area
from customers as c
left join orders as o
on c.customer_id = o.customer_id
where o.order_id is null;

-- Finish `tiffin_joins.sql` by writing the same never-ordered customers query using RIGHT JOIN, with 
-- `orders` on the left and `customers` on the right. Run the whole file and check both queries return 
-- the same 2 customers.

select 
	c.customer_name,
    c.area
from orders as o
right join customers as c
on o.customer_id = c.customer_id
where o.order_id is null;

