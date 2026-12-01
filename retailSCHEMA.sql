create database retailsales;

SELECT transaction_ID
FROM retail_sales_dataset
LIMIT 10;
-- table exist

-- 1. total transactions (rows), quantity, amount, ave amount 
SELECT
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_transaction_value
FROM retail_sales_dataset;

-- 2. how much revenue by product category 
SELECT
    product_category,
    COUNT(*) AS num_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total_amount), 2) AS revenue
FROM retail_sales_dataset
GROUP BY product_category
ORDER BY revenue DESC;

-- 3. Revenue and average spend by gender
SELECT
    gender,
    COUNT(*)                    AS transactions,
    ROUND(SUM(total_amount), 2) AS revenue,
    ROUND(AVG(total_amount), 2) AS avg_spend
FROM retail_sales_dataset
GROUP BY gender;

-- 4. Average age of customers per category
SELECT
    product_category,
    ROUND(AVG(age), 1) AS avg_customer_age,
    MIN(age)           AS youngest,
    MAX(age)           AS oldest
FROM retail_sales_dataset
GROUP BY product_category;

-- 5. High-value transactions (above average)
SELECT transaction_id, date, customer_id,
       product_category, total_amount
FROM retail_sales_dataset
WHERE total_amount > (SELECT AVG(total_amount) FROM retail_sales_dataset)
ORDER BY total_amount DESC
limit 100;

-- 5.1 Age-band segmentation
SELECT
    CASE
        WHEN age < 25 THEN '18-24'
        WHEN age BETWEEN 25 AND 34 THEN '25-34'
        WHEN age BETWEEN 35 AND 44 THEN '35-44'
        WHEN age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END                         AS age_band,
    COUNT(*)                    AS transactions,
    ROUND(SUM(total_amount), 2) AS revenue,
    ROUND(AVG(total_amount), 2) AS avg_spend
FROM retail_sales_dataset
GROUP BY age_band
ORDER BY revenue DESC;

-- 5.2 Top 50 customers by total spend
SELECT
    customer_id,
    COUNT(*)                    AS transactions,
    ROUND(SUM(total_amount), 2) AS lifetime_value,
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM retail_sales_dataset
GROUP BY customer_id
ORDER BY lifetime_value DESC
LIMIT 50;

-- 5.3 Best-selling price point per category
SELECT
    product_category,
    price_per_unit,
    COUNT(*)           AS times_sold,
    SUM(quantity)      AS units
FROM retail_sales_dataset
GROUP BY product_category, price_per_unit
ORDER BY product_category, units DESC;

-- 5.4 Preferred category by gender and age band
WITH seg AS (
    SELECT
        gender,
        CASE
            WHEN age < 25 THEN '18-24'
            WHEN age BETWEEN 25 AND 34 THEN '25-34'
            WHEN age BETWEEN 35 AND 44 THEN '35-44'
            WHEN age BETWEEN 45 AND 54 THEN '45-54'
            ELSE '55+'
        END AS age_band,
        product_category,
        SUM(total_amount) AS revenue,
        RANK() OVER (
            PARTITION BY gender,
            CASE
                WHEN age < 25 THEN '18-24'
                WHEN age BETWEEN 25 AND 34 THEN '25-34'
                WHEN age BETWEEN 35 AND 44 THEN '35-44'
                WHEN age BETWEEN 45 AND 54 THEN '45-54'
                ELSE '55+'
            END
            ORDER BY SUM(total_amount) DESC
        ) AS rnk
    FROM retail_sales_dataset 
    GROUP BY gender, age_band, product_category
)
SELECT gender, age_band, product_category, revenue
FROM seg
WHERE rnk = 1;








