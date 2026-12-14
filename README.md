# superstore-sales-analysis
Superstore Sales Analysis (SQL)

What this is
An exploratory analysis of a US retail sales dataset, written in SQL. The goal was to understand which product categories drive revenue, and how customers choose shipping options.

The data
Kaggle "Superstore Sales" dataset, loaded into SQLite as the table train. It covers [N] order lines across 4,922 orders, 793 customers and 1,861 products. Each row is one order line: one product on one order.

- Cleaned the raw file in Excel before loading it into SQLite.
- Profiled the data: counted distinct orders, customers and products.
- Aggregated sales by category and sub-category, and built the view vw_Category_Sales to hold orders and sales per sub-category.
- Ranked products within each city using a window function, RANK() OVER (PARTITION BY City ORDER BY ...), to find the top products per city.
- Compared shipping options by order volume and revenue.
- Measured the gap between order date and ship date to test whether shipping time relates to sales

What I found
- Sales total about $2.26M across three categories that sit close together: Technology ($827K, 36.6%), Furniture ($729K, 32.2%) and Office Supplies ($705K, 31.2%). Technology leads, but only 17% ahead of the smallest.
- 4,922 orders came from 793 customers, about 6 orders per customer on average, so a meaningful share of revenue is repeat business.
- Standard Class carries the largest share of orders and revenue, even though it is the slowest option. Customers appear to prioritise price over speed.

Limitations
- Sales is revenue, not profit. The dataset has no cost, discount or profit columns, so a category can top the sales ranking and still lose money.
- The data covers a single retailer, so the shipping pattern may not generalise.
