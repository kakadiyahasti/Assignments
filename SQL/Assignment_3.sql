/* 
Write a restock alert in `kirana_where.sql` that returns product_name, category and 
stock_qty from `products` for items with stock_qty below 20, and a second query returning 
products priced at or above 150 using `>=`. Both queries must return at least 3 rows. 
Hint: Run `USE kirana_store_db;` at the top of the file.*/

use kirana_store_db;
select * from products;

select 
	product_name,
    category,
    stock_qty,
    unit_price_inr
from products
where stock_qty < 20 and unit_price_inr >= 150;

/* 
Write a Diwali-offer query on `products` that returns items in the Snacks category or the Oils 
category, but only when unit_price_inr is at most 200. Use parentheses so the category check 
is evaluated as one group, then run it without the parentheses and keep both versions in 
`kirana_where.sql` with the row count of each as a comment. 
Hint: AND is evaluated before OR.*/

select 
	product_name,
    unit_price_inr,
    category
from products
where (category= 'snacks' or category = 'oils') and unit_price_inr <= 200;
# result rows : 6

select 
	product_name,
    unit_price_inr,
    category
from products
where category= 'snacks' or category = 'oils' and unit_price_inr <= 200;

#result rows : 6

/* Finish `kirana_where.sql` with a query on `sales` that returns rows where sale_date 
is not 2026-10-02 and quantity is not 1, written once with NOT and once with `<>`. 
Both versions must return the same rows, which you confirm by comparing counts. 
Run the full file top to bottom and submit it.*/ 

select *
from sales
where sale_date != '2026-10-02' and quantity <> 1 ;


