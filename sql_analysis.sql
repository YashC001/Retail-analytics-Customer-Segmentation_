use retail_analytics;


-- Check total customer records
SELECT COUNT(*) FROM retail_segmentation_data;

-- View first 10 records
SELECT * FROM retail_segmentation_data LIMIT 10;

-- Check table columns
DESCRIBE retail_segmentation_data;

-- 1. Total customers
SELECT COUNT(*) AS total_customers
FROM retail_segmentation_data;

-- 2. Average customer age
SELECT ROUND(AVG(age), 2) AS average_age
FROM retail_segmentation_data;

-- 3. Average annual income
SELECT ROUND(AVG(annual_income), 2) AS average_income
FROM retail_segmentation_data;

-- 4. Average monthly spending
SELECT ROUND(AVG(avg_monthly_spend), 2) AS average_monthly_spend
FROM retail_segmentation_data;

-- 5. Total unique regions
SELECT COUNT(DISTINCT region) AS total_regions
FROM retail_segmentation_data;


-- Customer count by segment
SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    ROUND(AVG(avg_monthly_spend), 2) AS avg_spending,
    ROUND(AVG(annual_income), 2) AS avg_income
FROM retail_segmentation_data
GROUP BY customer_segment
ORDER BY total_customers DESC;

-- Find the top 10 customers by monthly spending
SELECT
    customer_id,
    customer_segment,
    annual_income,
    avg_monthly_spend,
    region
FROM retail_segmentation_data
ORDER BY avg_monthly_spend DESC
LIMIT 10;


-- Rank customers based on average monthly spending
SELECT
    customer_id,
    customer_segment,
    avg_monthly_spend,
    DENSE_RANK() OVER (
        ORDER BY avg_monthly_spend DESC
    ) AS spending_rank
FROM retail_segmentation_data
LIMIT 20;


-- Analyze customer payment preferences
SELECT
    payment_method,
    COUNT(*) AS total_customers,
    ROUND(AVG(avg_monthly_spend), 2) AS avg_spending,
    ROUND(AVG(avg_order_value), 2) AS avg_order_value
FROM retail_segmentation_data
GROUP BY payment_method
ORDER BY total_customers DESC;

-- Analyze discount usage across customer segments
SELECT
    customer_segment,
    ROUND(AVG(discount_usage_rate) * 100, 2) AS avg_discount_usage,
    ROUND(AVG(avg_monthly_spend), 2) AS avg_monthly_spend
FROM retail_segmentation_data
GROUP BY customer_segment
ORDER BY avg_discount_usage DESC;