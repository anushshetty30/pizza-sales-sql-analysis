-- =========================================================
-- 9. Daily Trend of Total Orders
-- Calculate the total number of orders for each day of the week.
-- Identify the day with the highest number of orders.
-- =========================================================

select dayname(order_date) as Day_of_week,
count(distinct order_id) as total_orders
from pizza_sales
group by dayname(order_date)
order by total_orders desc

-- ============================================================
-- 10. Monthly Trend of Total Orders
-- Calculate the total number of unique orders for each month.
-- Identify the month(s) with the highest and lowest order volume.
-- Handle ties when multiple months have the same order volume.
-- ============================================================

with total_sales as (
select date_format(order_date, '%Y-%m') as order_month,
count(distinct order_Id) as total_orders,
dense_rank() over (order by count(distinct order_Id) desc) as highest_rank,
dense_rank() over (order by count(distinct order_Id)) as lowest_rank
from pizza_sales
group by date_format(order_date, '%Y-%m')
)
select order_month, total_orders,
case when highest_rank = 1 then 'Highest Orders'
	 when lowest_rank = 1 then 'Lowest Orders'
     end as Order_Rankings
from total_sales
where highest_rank = 1 or lowest_rank = 1
order by total_orders desc

-- ============================================================
-- 11. Monthly Revenue Trend
-- Calculate the total revenue generated for each month.
-- Identify the month with the highest revenue.
-- ============================================================

select date_format(order_date, '%Y-%m') as order_month,
sum(total_price) as total_revenue
from pizza_sales
group by date_format(order_date, '%Y-%m')
order by total_revenue desc
limit 1

-- ============================================================
-- 12. Percentage of Sales by Pizza Category
-- Calculate the percentage contribution of each pizza category to total revenue.
-- ============================================================

select sum(total_price) as total_revenue,
round(sum(case when pizza_category = 'Classic' then total_price else 0 end) * 100 / sum(total_price),2) as classic_sales_percentage,
round(sum(case when pizza_category = 'Veggie' then total_price else 0 end) * 100 / sum(total_price),2) as veggie_revenue_percentage,
round(sum(case when pizza_category = 'Supreme' then total_price else 0 end) * 100 / sum(total_price),2) as supreme_revenue_percentage,
round(sum(case when pizza_category = 'Chicken' then total_price else 0 end) * 100 / sum(total_price),2) as chicken_revenue_percentage
from pizza_sales

-- OR THIS SOLUTION --

SELECT
    pizza_category,
    SUM(total_price) AS revenue,
	SUM(SUM(total_price)) OVER () as total_revenue,
    Round(SUM(total_price) * 100.0 / SUM(SUM(total_price)) OVER (),2) AS revenue_percentage
FROM pizza_sales
GROUP BY pizza_category;

-- ============================================================
-- 13. Percentage of Sales by Pizza Size
-- Calculate the percentage contribution of each pizza size to total revenue.
-- ============================================================

select sum(total_price) as total_revenue,
round(sum(case when pizza_size = 'S' then total_price else 0 end) * 100 / sum(total_price),2) as Small_sales_percentage,
round(sum(case when pizza_size = 'M' then total_price else 0 end) * 100 / sum(total_price),2) as Medium_revenue_percentage,
round(sum(case when pizza_size = 'L' then total_price else 0 end) * 100 / sum(total_price),2) as Large_revenue_percentage,
round(sum(case when pizza_size = 'XL' then total_price else 0 end) * 100 / sum(total_price),2) as Extra_Large_revenue_percentage,
round(sum(case when pizza_size = 'XXL' then total_price else 0 end) * 100 / sum(total_price),2) as Double_Extra_Large_revenue_percentage
from pizza_sales

OR 

SELECT
    pizza_size,
    SUM(total_price) AS revenue,
    SUM(SUM(total_price)) OVER () as total_revenue,
    Round(SUM(total_price) * 100.0 / SUM(SUM(total_price)) OVER (),2) AS revenue_percentage
FROM pizza_sales
GROUP BY pizza_size;

-- ============================================================
-- 14. Average Orders and Pizzas per Day
-- For each day, calculate:
-- - Total Orders
-- - Total Pizzas Sold
-- Then calculate:
-- - Average Orders per Day
-- - Average Pizzas Sold per Day
-- ============================================================

with daily_sales as (
	select order_date, count(distinct order_id) as total_orders,
	sum(quantity) as total_pizzas
	from pizza_sales
	group by order_date
)
select order_date, total_orders, total_pizzas,
avg(total_orders) over () as avg_order_per_day,
avg(total_pizzas) over () as avg_pizza_per_day
from daily_sales

-- ============================================================
-- 15. Daily Orders Served
-- Calculate the number of unique orders served each day.
-- Identify the busiest and slowest days based on order volume.
-- ============================================================

with order_per_day as (
select order_date, count(distinct order_id) as total_unique_orders,
rank () over (order by count(distinct order_id) desc) as highest_rank,
rank () over (order by count(distinct order_id) asc) as lowest_rank
from pizza_sales
group by order_date
)
select order_date, total_unique_orders,
case when highest_rank = 1 then 'Busiest Day'
	 when lowest_rank = 1 then 'Slowest Day'
     end as Ranking_Days
from order_per_day
where highest_rank = 1 or lowest_rank = 1

-- ============================================================
-- 16. Busiest Operating Hours
-- Analyze order_time and determine the busiest hours of operation based on the number of unique orders.
-- ============================================================

select hour(order_time) as order_hour,  count(distinct order_id) as total_orders_per_hour
from pizza_sales
group by hour(order_time)
order by total_orders_per_hour desc
limit 1

-- ============================================================
-- 17. Peak Ordering Hour by Day
-- For each day of the week, identify the hour with the highest number of unique orders.
-- ============================================================

with orders_per_day as (
select dayname(order_date) as Order_Day, hour(order_time) as Order_Hour, count(distinct order_id) as total_orders,
rank() over (Partition by dayname(order_date) order by count(distinct order_id) desc) as rn
from pizza_sales
group by dayname(order_date), hour(order_time)
)
select Order_Day, Order_Hour, total_orders
from orders_per_day
where rn = 1
order by total_orders desc

-- ============================================================
-- 18. Top 10 Pizzas by Revenue
-- Find the top 10 pizzas generating the highest total revenue.
-- ============================================================

select pizza_name, sum(total_price) as total_revenue
from pizza_sales
group by pizza_name
order by total_revenue desc
limit 10

-- ============================================================
-- 19. Top 10 Pizzas by Quantity Sold
-- Find the top 10 pizzas based on total quantity sold.
-- ============================================================

select pizza_name, sum(quantity) as pizzas_sold
from pizza_sales
group by pizza_name
order by pizzas_sold desc
limit 10

-- ============================================================
-- 20. Top 10 Pizzas by Number of Orders
-- Find the top 10 pizzas based on the number of unique orders containing each pizza.
-- ============================================================

select pizza_name, count(distinct order_id) as total_orders
from pizza_sales
group by pizza_name
order by total_orders desc
limit 10
