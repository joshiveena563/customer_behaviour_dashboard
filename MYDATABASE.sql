CREATE DATABASE IF NOT EXISTS mydatabase;
use mydatabase;
select * from mytable limit 20 ;

select product_name ,
ROUND(100 * SUM(CASE WHEN discount = "yes" THEN 1 ELSE 0 END) /COUNT(*),2) as discount_rate
from mytable
group by product_name
order by discount_rate desc
limit 5 ;

# REGIONAL AND CITY PERFORMANCE
SELECT 
    region, 
    city, 
    COUNT(order_id) AS total_orders
FROM mytable
GROUP BY region, city
ORDER BY total_orders DESC
LIMIT 10;

# SHIPPING AND AVG DELIVERY TIME

SELECT 
    ship_mode, 
    COUNT(order_id) AS total_shipments,
    ROUND(AVG(DATEDIFF(ship_date, order_date)), 2) AS avg_days_to_ship
FROM mytable
GROUP BY ship_mode
ORDER BY avg_days_to_ship ASC;


# MOST FREQUENT CUSTOMERS

SELECT 
    customer_id, 
    customer_name, 
    COUNT(order_id) AS order_count
FROM mytable
GROUP BY customer_id, customer_name
ORDER BY order_count DESC
LIMIT 10;


# top 10 most profitable products

SELECT product_name , category , 
SUM(quantity) AS units_sold ,
ROUND(SUM(sales),2) AS  total_sales ,
ROUND(SUM(profit) , 2) AS total_profit
FROM mytable
GROUP BY product_name , category
ORDER BY total_profit DESC
LIMIT 10 ;


# YEARLY SALES AND PROFIT

SELECT 
    YEAR(order_date) AS order_year,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM mytable
GROUP BY order_year
ORDER BY order_year ASC;



