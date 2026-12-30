# Coffee Shop Sales Analysis

Analysis of 10,000 cafe transactions from 2023, focused on revenue performance and POS data quality.

![Dashboard](dashboard_preview.png)

## Tools

- SQL (PostgreSQL)
- Excel / Power Query
- Power BI

## What I did

- Cleaned the raw POS data in Power Query without deleting problematic rows.
- Added a data quality flag to keep track of invalid items, calculation errors and lost payment information.
- Restored missing prices and items where it could be done safely from the menu price list.
- Wrote SQL queries to analyse product performance, monthly seasonality, weekly rhythm and POS data quality.
- Built a Power BI dashboard with revenue, orders, average order value and data quality audit.

## Key findings

- Total revenue: **$89,063.50**
- Average order value: **$8.93**
- Salad, Sandwich and Smoothie generate **51.8%** of total revenue.
- Coffee has the highest order volume but ranks only 6th in revenue, which makes it a good candidate for combo offers.
- Tuesday has the highest average order value (**$9.21**), while Wednesday has the lowest revenue and average order value (**$8.72**).
- **92.53%** of transactions are clean. The remaining issues are evenly distributed, which suggests a system-wide POS problem rather than one faulty terminal.

## Data limitations

- Unknown items account for **$5,268** of revenue and are excluded from the revenue-by-product chart.
- **460 transactions** have no date and are excluded from monthly and weekly views.

## Files

- `dirty_cafe_sales.csv` — raw data
- `CLEAN_CAFE_SALES_FINAL.csv` — cleaned data
- `cleaning.xlsx` — Excel cleaning workbook
- SQL files — analysis queries with findings
- `Cafe_Sales_Dashboard.pbix` / `.pdf` — Power BI dashboard
