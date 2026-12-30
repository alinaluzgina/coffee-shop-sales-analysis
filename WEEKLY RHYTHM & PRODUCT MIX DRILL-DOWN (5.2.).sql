-- 5.2 Drill-down: Product mix comparison between Tuesday (2) and Thursday (4)
SELECT 
    TRIM(TO_CHAR(transaction_date, 'Day')) AS day_of_week,
    COALESCE(item, 'Unknown') AS product,
    COUNT(*) AS orders_count,
    SUM(quantity) AS units_sold,
    SUM(total_spent) AS revenue
FROM cafe_sales
WHERE EXTRACT(ISODOW FROM transaction_date) IN (2, 4)
GROUP BY day_of_week, COALESCE(item, 'Unknown')
ORDER BY product, day_of_week