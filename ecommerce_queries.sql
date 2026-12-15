-- ====================================================
-- E-Commerce Analysis (PostgreSQL)
-- Data: Kaggle "E-Commerce Data" (UK online retailer, Dec 2010 - Dec 2011)
-- ====================================================

/* SETUP (already done, kept for reference)
ALTER DATABASE ecommerce_db SET datestyle TO 'ISO, MDY';

CREATE TABLE orders (
    invoice_no   TEXT,
    stock_code   TEXT,
    description  TEXT,
    quantity     INTEGER,
    invoice_date TIMESTAMP,
    unit_price   NUMERIC(10,2),
    customer_id  TEXT,
    country      TEXT
);
-- data.csv imported with pgAdmin Import/Export (csv, header, LATIN1)
*/

-- 1. Check the import: expected 541,909 rows
SELECT COUNT(*) FROM orders;

-- 2. DATA QUALITY: rows with zero or negative quantity (10,624)
SELECT COUNT(*) FROM orders WHERE quantity <= 0;

-- 3. Cancelled invoices start with C (9,288)
SELECT COUNT(*) FROM orders WHERE invoice_no LIKE 'C%';

-- 4. Positive quantity but price zero or less (1,185): no customer, no money
SELECT COUNT(*) FROM orders WHERE quantity > 0 AND unit_price <= 0;

-- 5. Gross sales, cancellations ignored (10,666,684.54)
-- Note: the early orders_clean table did this, so it overstates sales.
SELECT ROUND(SUM(quantity * unit_price), 2) AS gross_sales
FROM orders
WHERE quantity > 0 AND unit_price > 0;

-- 6. Net sales, cancellations subtracted (9,769,872.05)
SELECT ROUND(SUM(quantity * unit_price), 2) AS net_sales
FROM orders
WHERE unit_price > 0;

-- 7. Example of a cancelled order: 80,995 items sold, then cancelled
SELECT invoice_no, quantity, unit_price, invoice_date
FROM orders
WHERE description LIKE 'PAPER CRAFT%';

-- 8. Stock codes that are not products (postage, fees, discounts)
SELECT stock_code, MIN(description) AS example_description, COUNT(*) AS row_count
FROM orders
WHERE stock_code !~ '^[0-9]'
GROUP BY stock_code
ORDER BY row_count DESC;

-- 9. Top 10 real products by net sales
SELECT description,
       SUM(quantity) AS units_sold,
       ROUND(SUM(quantity * unit_price), 2) AS net_sales
FROM orders
WHERE unit_price > 0
  AND stock_code NOT IN ('POST','DOT','C2','M','m','D','S','AMAZONFEE','CRUK','B')
  AND stock_code NOT LIKE 'BANK%'
  AND stock_code NOT LIKE 'gift%'
GROUP BY description
ORDER BY net_sales DESC
LIMIT 10;

-- 10. Net sales and customers by country (UK is about 84%)
SELECT country,
       ROUND(SUM(quantity * unit_price), 2) AS net_sales,
       COUNT(DISTINCT customer_id) AS customers
FROM orders
WHERE unit_price > 0
GROUP BY country
ORDER BY net_sales DESC
LIMIT 10;

-- 11. Net sales by month (peak: Nov 2011; Dec 2011 is incomplete)
SELECT DATE_TRUNC('month', invoice_date)::date AS month,
       ROUND(SUM(quantity * unit_price), 2) AS net_sales
FROM orders
WHERE unit_price > 0
GROUP BY month
ORDER BY month;