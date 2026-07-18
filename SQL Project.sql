create database bikes;

		* task 3 *

SELECT o.order_id,o.order_date,p.product_name,oi.quantity,oi.list_price,oi.discount FROM orders o
INNER JOIN order_items oi ON o.order_id = oi.order_id
INNER JOIN products p ON oi.product_id = p.product_id;

         * task 4 *
       
SELECT store_id,SUM((list_price * quantity) - discount) AS total_sales FROM order_items oi
JOIN orders o on oi.order_id = o.order_id group by store_id;


		  * task 5 *

SELECT p.product_name,
SUM(oi.quantity) AS total_quantity FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name ORDER BY total_quantity DESC LIMIT 5;


		   * task 6 *
        
        
SELECT c.customer_id, c.first_name, COUNT(DISTINCT o.order_id) AS total_orders, 
SUM(oi.quantity) AS total_items, SUM((oi.list_price * oi.quantity)-oi.discount) AS total_spent FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id 
GROUP BY c.customer_id,c.first_name;


		   * task 7 *

select c.customer_id, c.first_name, c.last_name, 
sum((oi.list_price * oi.quantity) - oi.discount) as total_spend,
case
 when 
sum((oi.list_price * oi.quantity) - oi.discount) < 1000 then 'low'
 when 
sum((oi.list_price * oi.quantity) - oi.discount) between 1000 and 5000 then 'medium'
else 'high'
end as spending_bracket from customers c
join orders o on c.customer_id =o.customer_id
join order_items oi on o.order_id = oi.order_id
group by c.customer_id, c.first_name, c.last_name order by total_spend desc;


		    * task 8 *
SELECT s.staff_id, s.first_name,
SUM((oi.list_price*oi.quantity)-oi.discount) AS revenue FROM staffs s
JOIN orders o ON s.staff_id=o.staff_id
JOIN order_items oi ON o.order_id=oi.order_id
GROUP BY s.staff_id,s.first_name;


		    * task 9 *
        
SELECT product_id, store_id, quantity FROM stocks WHERE quantity < 10;


		    * task 10 *
CREATE TABLE customer_segments (
customer_id INT,
recency INT,
frequency INT,
monetary DECIMAL(10,2),
segment VARCHAR(50)
);


show databases;
use bikes;


select * from customer_segments;