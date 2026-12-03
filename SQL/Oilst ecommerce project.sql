create database ecommerce ;
use ecommerce ;

select * from master ;

-- Q1. What is the total revenue?
select sum(price) as total_revenue from master ;

-- Q2. How many orders are there?
select count(distinct order_id) as Total_orders from master ;

-- Q3. How many customers and sellers are there?
select count(distinct customer_unique_id) as customers , count(distinct seller_id) as seller from master ;

-- Q4. How many orders are in each status?
select order_status , count(distinct order_id) as orders from master group by order_status order by orders desc  ;

-- Q5. Which 10 categories earn the most revenue?
select sum(price) as total_revenue , product_category_name_english from master group by product_category_name_english order by total_revenue desc limit 10 ;

-- Q6. Which states have the most orders?
select count(distinct order_id) as orders , customer_state from master group by customer_state order by orders desc ;

-- Q7. Which 10 cities have the most customers?
select count(distinct customer_unique_id) as total_customers , customer_city from master group by customer_city order by total_customers desc limit 10 ;

-- Q8. What is the revenue for each month?
select order_month , sum(price) as revenue from master group by order_month order by order_month ;

-- Q9. What is the revenue for each year?
select year(order_purchase_timestamp) as year , sum(price) from master group by year(order_purchase_timestamp) order by year ;

-- Q10. What is the average order value?
select sum(price) / count(distinct order_id) as average_order_value from master;

-- Q11. What is the average delivery time (in days)?
select avg(delivery_days) as delivery_time from master ;

-- Q12. What is the average delivery time in each state?
select avg(delivery_days) as delivery_days , customer_state from master WHERE delivery_days IS NOT NULL GROUP BY customer_state ORDER BY delivery_days DESC; 

-- Q13. How many deliveries are late vs on time?
select late_delivery , count(*) as items from master WHERE late_delivery IS NOT NULL group by late_delivery ;

-- Q14. Do late deliveries get lower review scores?
select late_delivery , avg(review_score) as scores  from master WHERE late_delivery IS NOT NULL group by late_delivery ;

-- Q15. Which 10 categories have the lowest review score?
select product_category_name_english , avg(review_score) as score  from master group by product_category_name_english HAVING COUNT(*) >= 100 order by score asc limit 10 ;

-- Q16. Which 10 sellers earn the most revenue?
select sum(price) as revenue , seller_id from master group by seller_id order by revenue desc limit 10; 

-- Q17. Which 10 customers placed the most orders?
SELECT customer_unique_id, COUNT(DISTINCT order_id) AS orders FROM master GROUP BY customer_unique_id ORDER BY orders DESC LIMIT 10;

-- Q18. Which states have the highest shipping (freight) cost?
select customer_state , avg(freight_value) as avg_freight from master group by customer_state order by avg_freight desc ;

