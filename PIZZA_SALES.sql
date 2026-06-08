create database pizza;
use pizza;
select*from pizza;
/*1. Total Revenue:*/
SELECT SUM(total_price) AS Total_Revenue FROM pizza_sales;
/*2. Avg total value:*/
SELECT (SUM(total_price) / COUNT(DISTINCT order_id)) AS Avg_order_Value FROM pizza_sales;
/*3.total pizza :*/
SELECT SUM(quantity) AS Total_pizza_sold FROM pizza_sales;
/*4. total orders:*/
SELECT COUNT(DISTINCT order_id) AS Total_Orders FROM pizza_sales;
/*5. avg pizza per order:*/
SELECT CAST(CAST(SUM(quantity) AS DECIMAL(10,2)) / 
CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2))
AS Avg_Pizzas_per_order
FROM pizza_sales;
/*6. Total Revenue:*/
SELECT ORDER_DATE FROM  pizza_sales;

SELECT order_date,STR_TO_DATE(order_date, '%m/%d/%Y') AS converted_date
FROM pizza_sales
LIMIT 10;

SELECT DAYNAME(STR_TO_DATE(order_date, '%m/%d/%Y')) AS order_day,
COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY order_day;

/*Hourly Trend for Orders*/
SELECT HOUR (order_time) as order_hours, COUNT(DISTINCT order_id) as total_orders
from pizza_sales
group by HOUR (order_time)
order by HOUR (order_time);

/*peak hour */
SELECT HOUR(order_time) AS hour,
COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY HOUR 
ORDER BY total_orders DESC;

/*% of Sales by Pizza Category*/
SELECT pizza_category, CAST(SUM(total_price) AS DECIMAL(10,2)) as total_revenue,
CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) from pizza_sales) AS DECIMAL(10,2)) AS PCT
FROM pizza_sales
GROUP BY pizza_category;

/*% of Sales by Pizza Size*/
SELECT pizza_size, CAST(SUM(total_price) AS DECIMAL(10,2)) as total_revenue,
CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) from pizza_sales) AS DECIMAL(10,2)) AS PCT
FROM pizza_sales
GROUP BY pizza_size
ORDER BY pizza_size;

/*Total Pizzas Sold by Pizza Category*/
SELECT pizza_category, SUM(quantity) as Total_Quantity_Sold
FROM pizza_sales
WHERE MONTH(order_date) = 2
GROUP BY pizza_category
ORDER BY Total_Quantity_Sold DESC;

/*Top 5 Best Sellers by Total Pizzas Sold
*/
SELECT  pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC
limit 5;

/*Bottom 5 Best Sellers by Total Pizzas Sold
*/
SELECT pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold ASC
limit 5;




