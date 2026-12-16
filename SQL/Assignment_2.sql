use kirana_store_db;

/*
Write a query in `kirana_select.sql` (starting with `USE kirana_store_db;`) that returns product_name, 
category and unit_price_inr from `products`, renaming them with AS to `Item`, `Section` and `Price (Rs)`. 
The result must show 12 rows and 3 renamed columns. Hint: An alias that contains spaces or brackets must 
be wrapped in backticks*/

select 
	product_name as item,
    category as section,
    unit_price_inr as 'price (RS)'
from products;	

/*
Add a query to `kirana_select.sql` that returns product_name plus two calculated columns 
from `products`: `stock_value_inr` (unit_price_inr multiplied by stock_qty) and 
`price_after_5pct_hike` (unit_price_inr multiplied by 1.05). Use AS for both and check 
three rows against a calculator. Constraint: Do not use WHERE, because filtering is taught 
in the next session.*/
select * from products;

select 
     product_name,
     (unit_price_inr * stock_qty) as stock_value_inr,
     (unit_price_inr * 1.05) as price_after_5pct_hike
from products;

select * from sales;

