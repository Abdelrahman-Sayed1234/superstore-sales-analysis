# Superstore Sales Analysis (SQL)

## What this is
An exploratory analysis of a US retail sales dataset, written in SQL. The goal was to understand which product categories drive revenue and how customers choose shipping options.

## The data
Kaggle "Superstore Sales" dataset, loaded into SQLite as the table `train`. It covers 4,922 orders, 793 customers and 1,861 products. Each row is one order line: one product on one order.

## What I did
- Cleaned the raw file in Excel before loading it into SQLite.
- Profiled the data: counted distinct orders, customers and products.
- Aggregated sales by category and sub-category, and built the view `vw_Category_Sales`.
- Ranked products within each city using a window function, `RANK() OVER (PARTITION BY City ORDER BY ...)`, to find the top products per city.
- Compared shipping modes by order volume and revenue.
- Measured the gap between order date and ship date to test whether shipping time relates to sales.

Tools: SQLite, DBeaver, Excel.

## What I found
- Sales across the three categories are fairly close (about 827K, 729K and 705K).
- Standard Class has the most orders and revenue even though it is the slowest shipping mode. It is also the cheapest default option, so the likely reading is that customers prioritise price over speed.

## Limitations
- "Sales" is revenue, not profit. A category with high sales can still be unprofitable, so these results say nothing about profit.
- Dates are stored as text, so the order-to-ship gap was calculated on text-converted dates and should be treated as approximate.

## Next
- Add profit to the analysis.
- Build a Power BI dashboard from the same data.
