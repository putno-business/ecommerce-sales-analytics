CREATE DATABASE IF NOT EXISTS portfolio_ecommerce;
USE portfolio_ecommerce;

CREATE TABLE sales_data (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    product_category VARCHAR(50),
    region VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10, 2),
    discount DECIMAL(4, 2),
    payment_method VARCHAR(50),
    delivery_days INT,
    customer_rating DECIMAL(3, 1),
    revenue DECIMAL(10, 2),
    order_month VARCHAR(10)
);

SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/ecommerce_sales_analytics_5000.csv'
INTO TABLE sales_data
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS; -- Mengabaikan baris pertama karena itu adalah header (nama kolom)

-- 1. Executive KPI Summary
SELECT 
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(SUM(revenue), 2) AS total_revenue,
    ROUND(AVG(revenue), 2) AS average_order_value,
    ROUND(AVG(customer_rating), 2) AS average_rating,
    ROUND(AVG(delivery_days), 1) AS avg_delivery_days
FROM sales_data;

-- 2. Monthly Revenue Trend & MoM Growth Rate
WITH monthly_sales AS (
    SELECT 
        order_month,
        ROUND(SUM(revenue), 2) AS monthly_revenue,
        COUNT(order_id) AS total_orders
    FROM sales_data
    GROUP BY order_month
)
SELECT 
    order_month,
    monthly_revenue,
    total_orders,
    LAG(monthly_revenue, 1) OVER (ORDER BY order_month) AS previous_month_revenue,
    ROUND(
        ((monthly_revenue - LAG(monthly_revenue, 1) OVER (ORDER BY order_month)) 
        / LAG(monthly_revenue, 1) OVER (ORDER BY order_month)) * 100, 2
    ) AS mom_growth_percentage
FROM monthly_sales
ORDER BY order_month;

-- 3. Top Product Category per Region using DENSE_RANK()
WITH category_rankings AS (
    SELECT 
        region,
        product_category,
        ROUND(SUM(revenue), 2) AS total_revenue,
        COUNT(order_id) AS total_orders,
        DENSE_RANK() OVER (
            PARTITION BY region 
            ORDER BY SUM(revenue) DESC
        ) AS rank_in_region
    FROM sales_data
    GROUP BY region, product_category
)
SELECT 
    region,
    rank_in_region,
    product_category,
    total_revenue,
    total_orders
FROM category_rankings
WHERE rank_in_region <= 3
ORDER BY region, rank_in_region;

-- 4. Customer RFM Metrics
WITH rfm_base AS (
    SELECT 
        customer_id,
        -- Menghitung hari sejak transaksi terakhir (dihitung dari tanggal order paling akhir di dataset)
        DATEDIFF(
            (SELECT MAX(order_date) FROM sales_data), 
            MAX(order_date)
        ) AS recency_days,
        COUNT(order_id) AS frequency,
        ROUND(SUM(revenue), 2) AS monetary_value,
        ROUND(AVG(customer_rating), 1) AS avg_rating_given
    FROM sales_data
    GROUP BY customer_id
)
SELECT 
    customer_id,
    recency_days,
    frequency,
    monetary_value,
    avg_rating_given,
    CASE 
        WHEN frequency >= 5 AND monetary_value >= 4000 THEN 'VIP / Champions'
        WHEN frequency >= 3 AND recency_days <= 90 THEN 'Loyal Customers'
        WHEN recency_days > 180 THEN 'At Risk / Churn'
        ELSE 'Regular Customers'
    END AS customer_segment
FROM rfm_base
ORDER BY monetary_value DESC;

-- 5. Delivery Performance vs Customer Satisfaction
SELECT 
    region,
    payment_method,
    ROUND(AVG(delivery_days), 1) AS avg_delivery_days,
    ROUND(AVG(customer_rating), 2) AS avg_customer_rating,
    ROUND(AVG(discount) * 100, 1) AS avg_discount_percentage,
    COUNT(order_id) AS total_orders
FROM sales_data
GROUP BY region, payment_method
ORDER BY region, avg_delivery_days DESC;