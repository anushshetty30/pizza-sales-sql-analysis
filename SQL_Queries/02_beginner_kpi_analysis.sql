-- =========================================================
-- 1. Total Revenue
-- Calculate the total revenue generated from all pizza sales.
-- =========================================================

SELECT SUM(total_price) AS total_revenue
FROM pizza_sales

-- =========================================================
-- 2. Total Pizzas Sold
-- Calculate the total number of pizzas sold during the entire period.
-- =========================================================

Select Sum(quantity) as total_pizzas 
from pizza_sales

-- =========================================================
-- 3. Total Orders
-- Calculate the total number of unique orders placed during the entire period.
-- =========================================================

Select Count(distinct order_id) as unique_orders 
from pizza_sales
