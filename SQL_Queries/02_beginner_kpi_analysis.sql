-- =========================================================
-- Q1. Total Revenue
-- Calculate the total revenue generated from all pizza sales.
-- =========================================================

SELECT 
    SUM(total_price) AS total_revenue
FROM pizza_sales;
