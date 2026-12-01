# MySQL_Data_Analysis_Basics


### 1. Total transactions, amount, and average amount to 2 decimal places
-- total transactions (rows), quantity, amount, ave amount 
SELECT
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_transaction_value
FROM retail_sales_dataset;
<img width="1366" height="592" alt="Screenshot (29)" src="https://github.com/user-attachments/assets/d49ae657-1d92-4178-8e0b-f8e283a72453" />

 

###  2. how much revenue by product category
SELECT
    product_category,
    COUNT(*) AS num_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total_amount), 2) AS revenue
FROM retail_sales_dataset
GROUP BY product_category
ORDER BY revenue DESC;
<img width="1366" height="585" alt="Screenshot (30)" src="https://github.com/user-attachments/assets/db1233a5-2cf7-4ee3-ba32-d3f7eff0c719" />



### 3. Revenue and average spend by gender
SELECT
    gender,
    COUNT(*)                    AS transactions,
    ROUND(SUM(total_amount), 2) AS revenue,
    ROUND(AVG(total_amount), 2) AS avg_spend
FROM retail_sales_dataset
GROUP BY gender;
<img width="1366" height="596" alt="Screenshot (31)" src="https://github.com/user-attachments/assets/346f227f-7b9a-4c2f-be63-1f240afb7c4a" />




### 4. Average age of customers per category
SELECT
    product_category,
    ROUND(AVG(age), 1) AS avg_customer_age,
    MIN(age)           AS youngest,
    MAX(age)           AS oldest
FROM retail_sales_dataset
GROUP BY product_category;
<img width="1366" height="597" alt="Screenshot (32)" src="https://github.com/user-attachments/assets/11ce715b-b822-40e9-88f5-78916fc1e105" />

### 5.1 Age-band segmentation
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
<img width="1366" height="601" alt="Screenshot (33)" src="https://github.com/user-attachments/assets/02dffe65-4671-4ddd-aed5-8d4a34a03ca7" />

### 5.2 Top 50 customers by total spend
SELECT
    customer_id,
    COUNT(*)                    AS transactions,
    ROUND(SUM(total_amount), 2) AS lifetime_value,
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM retail_sales_dataset
GROUP BY customer_id
ORDER BY lifetime_value DESC
LIMIT 50;
-- the list shows top 17 due to excels dimension on view
<img width="1366" height="592" alt="Screenshot (34)" src="https://github.com/user-attachments/assets/f0ac527d-54f5-4197-9e56-b80e1e24ec00" />

### 5.3 Best-selling price point per category
SELECT
    product_category,
    price_per_unit,
    COUNT(*)           AS times_sold,
    SUM(quantity)      AS units
FROM retail_sales_dataset
GROUP BY product_category, price_per_unit
ORDER BY product_category, units DESC;
<img width="1366" height="596" alt="Screenshot (36)" src="https://github.com/user-attachments/assets/bb3c2eb4-2f97-4643-904a-c6fe44ef0ff9" />

### 5.4 Preferred category by gender and age band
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
<img width="1366" height="596" alt="Screenshot (36)" src="https://github.com/user-attachments/assets/59e3e918-af4b-4d1d-af98-69e4092ca06a" />

