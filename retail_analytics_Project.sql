-- Create the Database.
create schema retail_analytics_project;
use retail_analytics_project;

-- Create a raw sales table and import CSV data.
CREATE TABLE raw_sales (
    order_id VARCHAR(20),
    order_date DATE,
    customer_id VARCHAR(20),
    customer_name VARCHAR(100),
    product VARCHAR(50),
    category VARCHAR(50),
    quantity INT,
    sales INT,
    region VARCHAR(10),
    payment_method VARCHAR(50)
);

-- Data exploration  
SELECT 
    *
FROM
    raw_sales
LIMIT 10;

SELECT 
    COUNT(*)
FROM
    raw_sales;
    
-- Clean and arrange the raw data.
-- Check the missing date
SELECT 
    COUNT(*)
FROM
    raw_sales
WHERE
    order_date IS NULL;
    
-- Check the missing sales
SELECT 
    COUNT(*)
FROM
    raw_sales
WHERE
    sales IS NULL;
    
-- Check duplicate orders
SELECT 
    order_id, COUNT(*)
FROM
    raw_sales
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Create table dim_customer.
CREATE TABLE dim_customer AS 
SELECT customer_id, 
	   customer_name, 
       region 
FROM raw_sales
WHERE
    customer_id IS NOT NULL;
    
-- Data exploration
SELECT 
    *
FROM
    dim_customer
LIMIT 10;

-- Create table dim_product.
CREATE TABLE dim_product AS 
SELECT product, 
	   category 
FROM raw_sales
WHERE
    product IS NOT NULL;
    
-- Data exploration
SELECT 
    *
FROM
    dim_product
LIMIT 10;

-- Create table sales(fact table).
CREATE TABLE fact_sales AS 
SELECT order_id,
       order_date,
       customer_id,
       customer_name,
       product,
       quantity,
       sales,
       payment_method 
FROM raw_sales
WHERE order_date IS NOT NULL
AND sales IS NOT NULL;

-- Data exploration
SELECT 
    *
FROM
    fact_sales
LIMIT 10;

SELECT 
    COUNT(*)
FROM
    raw_sales;
    
SELECT 
    COUNT(*)
FROM
    fact_sales;
    

