--SANITY CHECK (Data Integrity & Revenue Verification)
--Goal: check for duplicate IDs, verify the date range, and confirm total revenue.
--Findings: 10000 unique orders for the full year 2023. Caught and fixed an Excel
--local bug (serial date 46143 instead of 1.5 for Tea in 3 rows).
--Clean total revenue: 89063.5$ | Average order value: 8.93$
Select
count (*) AS total_transactions, 
count(distinct transaction_id) AS unique_ids, 
MIN(transaction_date) AS start_date, 
MAX(transaction_date) AS end_date, 
SUM(total_spent) AS total_revenue,
ROUND(AVG(total_spent), 2) AS avg_check
FROM cafe_sales
