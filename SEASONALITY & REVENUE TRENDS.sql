--MONTHLY SEASONALITY & REVENUE TRENDS
--GOAL: Evaluate monthly fluctuations in order volume, total revenue and AOV
--Findings:
--1.Stable AOV: Average order value fluctuates within a narrow band
--(8.72$-9.31$), peaking in April, February, and December, with
--slight dips during summer months.
--2.Traffic vs. Check size: October records the highest order volume but
--one of the lowest AOVs, suggesting a shift toward lower-priced items
--(e.g., hot beverage like tea/coffee) during autumn
SELECT DATE_TRUNC('month', transaction_date)::DATE AS sales_month,
       COUNT(*) AS orders_count,
	   SUM(total_spent) AS monthly_revenue,
	   ROUND(AVG(total_spent),2) AS avg_order_value
FROM cafe_sales
WHERE transaction_date IS NOT NULL
GROUP BY DATE_TRUNC('month', transaction_date)::DATE
ORDER BY sales_month