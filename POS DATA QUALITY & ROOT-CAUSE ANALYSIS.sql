--POS DATA QUALITY & ROOT-CAUSE ANALYSIS
--GOAL: Check if specific data issues (Invalid_item, Calculation_error)
-- Payment_info_lost) correlate with sales location or payment method
--Findings:
--1.Clean transactions account for approx.95-96% across all known payment methods
--(Cash, Credit Card, Digital Wallet) regardless of location.
--2.Error rates are evenly distributed (approx.3% Invalid_item, approx.1.5% calculation_error,
--proving the bug is system-wide rather than tied to a specific POS terminal.)
SELECT location, payment_method, data_issue_flag, 
        COUNT(*) AS tx_count,
		ROUND(COUNT(*)*100.0/SUM(COUNT(*))OVER(
             PARTITION BY
			    COALESCE(location, 'Unknown'),
				COALESCE (payment_method, 'Unknown')
		),2) AS pct_within_group
FROM cafe_sales
GROUP BY location, payment_method, data_issue_flag
ORDER BY location,   payment_method, tx_count DESC