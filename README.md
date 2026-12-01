# MySQL_Data_Analysis_Basics


### 1. Total transactions, amount, and average amount to 2 decimal places
-- total transactions (rows), quantity, amount, ave amount 
SELECT
    COUNT(*) AS total_transactions,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_transaction_value
FROM retail_sales_dataset;
<img width="1366" height="768" alt="Screenshot (29)" src="https://github.com/user-attachments/assets/5ff92f7e-4f3c-445a-8848-17dc932d6289" />
 

###  2. how much revenue by product category
SELECT
    product_category,
    COUNT(*) AS num_transactions,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total_amount), 2) AS revenue
FROM retail_sales_dataset
GROUP BY product_category
ORDER BY revenue DESC;
<img width="1366" height="768" alt="Screenshot (30)" src="https://github.com/user-attachments/assets/e755321d-2eb5-4da4-bb43-aff993925d54" />


### 3. Revenue and average spend by gender
SELECT
    gender,
    COUNT(*)                    AS transactions,
    ROUND(SUM(total_amount), 2) AS revenue,
    ROUND(AVG(total_amount), 2) AS avg_spend
FROM retail_sales_dataset
GROUP BY gender;
<img width="1366" height="768" alt="Screenshot (31)" src="https://github.com/user-attachments/assets/16c45f7d-b86c-4ab7-94a2-7ca8ef544a4b" />



### 4. Average age of customers per category
SELECT
    product_category,
    ROUND(AVG(age), 1) AS avg_customer_age,
    MIN(age)           AS youngest,
    MAX(age)           AS oldest
FROM retail_sales_dataset
GROUP BY product_category;
<img width="1366" height="768" alt="Screenshot (32)" src="https://github.com/user-attachments/assets/9c73bcc4-aa3b-4fd0-8428-e043ac5ec5bf" />
