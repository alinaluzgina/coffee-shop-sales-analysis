--PRODUCT PERFORMANCE & REVENUE MIX
--GOAL: Identify top revenue drivers, unit volumes, and 
--the revenue share of unidentifiable (NULL) items.
--Findings: 
--1)Revenue Drivers: Salad (19075$| 21.4%), Sandwich (13716$| 15.4%)
--and Smoothie (13344$| 14.98%) generate 51.8% of total revenue
--2)Traffic Drivers: Coffee leads in order volume (1284 orders, 3876 units)
--but ranks 6th in revenue (8.7%), making it ideal for combo upsells.
--3)Data quality Impact: Ambiguous items ('Unknown') account for 5% 
--of orders and 5.9% (5268$) of total revenue.

SELECT COALESCE(item, 'Unknown') AS product,
COUNT (*) AS orders_count,
SUM(quantity) AS total_units_sold,
SUM(total_spent) AS revenue,
ROUND(SUM(total_spent)*100.0/SUM(SUM(total_spent))OVER(),2) AS revenue_share_pct,
ROUND(AVG(total_spent), 2) AS avg_order_value
FROM cafe_sales
GROUP BY COALESCE(item, 'Unknown')
Order BY revenue DESC