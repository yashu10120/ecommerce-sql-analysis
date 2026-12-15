# E-Commerce Sales Analysis (SQL)

SQL analysis of about 540,000 orders from a UK online gift retailer (Dec 2010 to Dec 2011), using PostgreSQL and pgAdmin.

Dataset: [E-Commerce Data on Kaggle](https://www.kaggle.com/datasets/carrie1/ecommerce-data) (not uploaded here because of its size)

## Files
- `ecommerce_queries.sql`: all queries, with comments

## What I did
1. Loaded the CSV into PostgreSQL and fixed a date-format error (month/day/year)
2. Checked the data quality: cancelled orders, stock adjustments with zero price, and non-product codes such as postage and fees
3. Calculated sales, products, countries and monthly trends with SQL (SUM, COUNT, GROUP BY, ORDER BY, WHERE, DATE_TRUNC)

## Key Insights
1. Net sales were about £9.77M. Counting sales without subtracting cancellations gives £10.67M, which overstates the real total by about £897K (8.4%). One example is an order of 80,995 items that was cancelled 12 minutes later.
2. The Regency Cakestand 3 Tier is the top product by net sales (£164,762). The Jumbo Bag Red Retrospot sold more units among the top 10, but at a much lower price.
3. The United Kingdom is about 84% of net sales. The Netherlands and Ireland come next, each driven by very few customers (9 and 3).
4. Sales peak from September to November (about 36% of the total), with November 2011 the highest month at £1.46M. This points to pre-Christmas demand.

## Tools
PostgreSQL, pgAdmin, SQL
