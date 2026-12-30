--WEEKLY RHYTHM & PRODUCT MIX DRILL-DOWN (5.1.)
-- Goal: Identify weekly traffic/revenue patterns and explain why Thursday 
-- leads in total revenue while Tuesday achieves the highest AOV.
-- Findings:
-- 1.Tuesday delivers the highest AOV (9.21$) despite lower order volume, 
-- driven by stronger sales of high-ticket items (Sandwiches).
-- 2.Thursday leads in overall revenue due to higher customer traffic and 
-- increased volume of lower-priced beverages (Tea).
-- 3. Wednesday has the lowest revenue and AOV (8.72$).
Select
EXTRACT(ISODOW FROM transaction_date) AS day_num,
TRIM(TO_CHAR(transaction_date, 'Day')) AS day_of_week,
COUNT(*) AS order_count,
SUM(total_spent) As total_revenue,
ROUND(AVG(total_spent),2) AS avg_order_value
FROM cafe_sales
Where transaction_date IS NOT NULL
GROUP BY  day_num, day_of_week
Order By day_num ASC

