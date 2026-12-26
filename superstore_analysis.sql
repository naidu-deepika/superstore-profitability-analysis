USE superstore;
SET GLOBAL local_infile = 1;

-- empties only this table, so no rows get doubled
TRUNCATE TABLE orders_raw;

LOAD DATA LOCAL INFILE 'C:/Users/deepi/Documents/Superstore_Project/orders_clean.csv'
INTO TABLE orders_raw
CHARACTER SET latin1
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SELECT COUNT(*) FROM orders_raw;

CREATE VIEW orders AS
SELECT `Order ID` AS order_id, `Order Date` AS order_date,
       `Region` AS region, `State` AS state,
       `Product ID` AS product_id, `Product Name` AS product_name,
       `Category` AS category, `Sub-Category` AS sub_category,
       `Sales` AS sales, `Quantity` AS quantity,
       `Discount` AS discount, `Profit` AS profit
FROM orders_raw;

SELECT category, sub_category,
       ROUND(SUM(sales),0)  AS total_sales,
       ROUND(SUM(profit),0) AS total_profit,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS margin_pct,
       ROUND(AVG(discount)*100,1) AS avg_discount_pct
FROM orders
GROUP BY category, sub_category
ORDER BY total_profit;


USE superstore;
SELECT region, product_name,
       ROUND(SUM(sales),0)  AS total_sales,
       ROUND(SUM(profit),0) AS total_profit,
       ROUND(AVG(discount)*100,1) AS avg_discount_pct
FROM orders
GROUP BY region, product_id, product_name
HAVING SUM(profit) < 0
ORDER BY total_profit
LIMIT 10;


-- Q4: Yearly growth
SELECT YEAR(order_date) AS yr,
       ROUND(SUM(sales),0)  AS total_sales,
       ROUND(SUM(profit),0) AS total_profit,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS margin_pct
FROM orders
GROUP BY yr
ORDER BY yr;

USE superstore;

SELECT ROUND(SUM(profit)*92.9,0) AS loss_inr
FROM orders
WHERE discount > 0.20;

-- Q5: Loss from discounts above 20% (US $)
SELECT ROUND(SUM(profit),0) AS loss_usd
FROM orders
WHERE discount > 0.20;
