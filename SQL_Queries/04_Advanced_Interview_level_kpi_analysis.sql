-- 21. Top 5 Best-Selling Pizzas — Combined Analysis
-- Find the top 5 pizzas based on each of the following metrics:
-- - Total Revenue
-- - Total Quantity Sold
-- - Total Unique Orders
-- Compare the rankings and identify pizzas that consistently perform well across multiple metrics.

with pizza_analysis as (
select pizza_name, sum(total_price) as total_revenue,
sum(quantity) as total_quantity,
count(distinct order_id) as total_orders,
rank() over (Order by sum(total_price) desc) as rn_revenue,
rank() over (Order by sum(quantity) desc) as rn_quantity,
rank() over (Order by count(distinct order_id) desc) as rn_orders
from pizza_sales
group by pizza_name
)
select pizza_name, total_revenue, total_quantity, total_orders
from pizza_analysis
where rn_revenue <= 5 or
rn_quantity <= 5 or
rn_orders <= 5


-- 22. 5 Lowest-Performing Pizzas
-- Identify the 5 lowest-performing pizzas based on:
-- - Total Revenue
-- - Total Quantity Sold
-- - Total Unique Orders
-- Analyze whether the same pizzas appear among the lowest performers across all three metrics.

with pizza_analysis as (
select pizza_name, sum(total_price) as total_revenue,
sum(quantity) as total_quantity,
count(distinct order_id) as total_orders,
rank() over (Order by sum(total_price)) as rn_revenue,
rank() over (Order by sum(quantity)) as rn_quantity,
rank() over (Order by count(distinct order_id)) as rn_orders
from pizza_sales
group by pizza_name
)
select pizza_name, total_revenue, total_quantity, total_orders
from pizza_analysis
where rn_revenue <= 5 or
rn_quantity <= 5 or
rn_orders <= 5
