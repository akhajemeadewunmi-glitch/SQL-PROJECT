CREATE DATABASE Class_task;

use class_task;


create table assignment_table(
order_id int,
customer_name VARCHAR(100),
age INT,
city VARCHAR(50),
category VARCHAR(50),
product_name VARCHAR(100),
quantity INT, 
unit_price DECIMAL(10,2),
discount DECIMAL(4,2),
total_amount DECIMAL(12,2),
payment_method VARCHAR(50),
order_date DATE,
delivery_date DATE,
order_status VARCHAR(20),
rating DECIMAL(2,1),
employee_id INT);

use class_task;

Select order_id, customer_name, city, total_amount
from assignment_table;

Select * from assignment_table
where city = 'lagos';

Select * from assignment_table
where order_status = 'cancelled';

Select * from assignment_table
where total_amount > 5000
and order_status = 'completed';

Select * from assignment_table
where (city = 'kaduna' or city = 'abuja')
and rating = 5.0;

Select * from assignment_table
where age between 25 and 35
and payment_method = 'card';

Select * from assignment_table
where product_name like '%set%';

Select upper (customer_name) as customer_name 
from assignment_table;

select customer_name, length(customer_name) as name_length
from assignment_table;

select order_date,
extract(year from order_date) as order_year,
extract(month from order_date) as order_month,
extract(day from order_date) as order_day
from assignment_table;

Select order_id, customer_name, datediff(delivery_date, order_date)
as delivery_days
from assignment_table;

Select sum(total_amount) as total_revenue 
from assignment_table;

Select round(avg(unit_price), 2)
as avg_unit_price
from assignment_table;

Select max(total_amount) as max_order, 
min(total_amount) as min_order
from assignment_table;

Select count(*) as total_order
from assignment_table;

Select round(avg(discount), 4) as avg_discount
from assignment_table;

Select city, sum(total_amount) as total_revenue,
count(*) as order_count,
round(avg(rating), 2) as avg_rating
from assignment_table
group by city order by total_revenue desc;

Select category, min(unit_price) as min_price,
max(unit_price), round(avg(unit_price), 2) as avg_price
from assignment_table
group by category;

Select payment_method,sum(quantity) as total_quantity_sold,
sum(total_amount) as total_revenue
from assignment_table group by payment_method;

Select order_status,count(*) as order_count
from assignment_table group by order_status 
order by order_count desc;

Select employee_id, count(*) as order_count
from assignment_table group by employee_id having count(*) > 200
order by order_count desc;
