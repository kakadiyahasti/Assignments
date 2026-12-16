--  In `tiffin_service_db`, create `delivery_partners` (partner_id primary key, partner_name, manager_id) with 
-- 8 fictional partners, 2 of them having no manager, and write a SELF JOIN with LEFT JOIN that returns each 
-- partner_name with their manager's name as `manager_name`. Save it as `tiffin_advanced_joins.sql`. 
-- The result must have 8 rows, with NULL for the 2 top managers. 

use tiffin_service_db;

create table delivery_partners(
	partner_id INT PRIMARY KEY,
    partner_name VARCHAR(100) NOT NULL,
    manager_id INT NULL,
    CONSTRAINT fk_partners_manager
        FOREIGN KEY (manager_id) REFERENCES delivery_partners(partner_id)
);

INSERT INTO delivery_partners (partner_id, partner_name, manager_id) VALUES
    (1, 'Vikram Solanki', NULL),
    (2, 'Sunita Parmar', NULL),
    (3, 'Deepak Chauhan', 1),
    (4, 'Pooja Rathod', 1),
    (5, 'Harshil Trivedi', 1),
    (6, 'Kiran Vaghela', 2),
    (7, 'Nikhil Jadeja', 2),
    (8, 'Divya Makwana', 6);
    
select * from delivery_partners;

select 
	d.partner_name,
    m.partner_name as manager_name
from delivery_partners as d
left join delivery_partners as m
on d.manager_id = m.partner_id;

-- Create tables `meal_types` (Veg, Jain, Diet) and `delivery_slots` (Lunch, Dinner) and write a CROSS JOIN 
-- that returns every meal type with every slot as a 6-row menu grid. Add it to `tiffin_advanced_joins.sql`. 
-- Constraint: Do not write any ON condition.

CREATE TABLE meal_types (
    meal_type_id INT PRIMARY KEY,
    meal_name VARCHAR(30) NOT NULL
);

CREATE TABLE delivery_slots (
    slot_id INT PRIMARY KEY,
    slot_name VARCHAR(30) NOT NULL
);

INSERT INTO meal_types (meal_type_id, meal_name) VALUES
    (1, 'Veg'),
    (2, 'Jain'),
    (3, 'Diet');
    
INSERT INTO delivery_slots (slot_id, slot_name) VALUES
    (1, 'Lunch'),
    (2, 'Dinner');
    

select 
	m.meal_name as meal_type,
    s.slot_name as slot_type
from meal_types as m
cross join delivery_slots as s
order by m.meal_type_id, s.slot_id ;


-- Create `customer_feedback` (feedback_id, customer_id with no foreign key, rating 1 to 5) with 8 rows, 
-- of which 2 use a customer_id missing from `customers`. Write two queries, a LEFT JOIN and a RIGHT JOIN, 
-- that together list every unmatched row from both sides, which is what FULL OUTER JOIN would return. Add 
-- them to `tiffin_advanced_joins.sql`. Constraint: Do not use UNION yet.

CREATE TABLE customer_feedback (
    feedback_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5)
);

INSERT INTO customer_feedback (feedback_id, customer_id, rating) VALUES
    (1, 1, 5),
    (2, 2, 4),
    (3, 3, 4),
    (4, 4, 5),
    (5, 5, 3),
    (6, 6, 4),
    (7, 99, 2),
    (8, 105, 5);
    
select * 
from customers as c
left join customer_feedback as cf
on c.customer_id = cf.customer_id;

select * from customers;
select * from customer_feedback;
select 
	c.customer_id,
    c.customer_name,
    f.feedback_id,
    f.customer_id,
    f.rating
from customers as c
left join customer_feedback as f
on c.customer_id = f.customer_id
where f.feedback_id is null
order by c.customer_id ;

SELECT
    c.customer_id,
    c.customer_name,
    f.feedback_id,
    f.customer_id AS feedback_customer_id,
    f.rating
FROM customers AS c
RIGHT JOIN customer_feedback AS f
    ON c.customer_id = f.customer_id
WHERE c.customer_id IS NULL
ORDER BY f.feedback_id;
    

