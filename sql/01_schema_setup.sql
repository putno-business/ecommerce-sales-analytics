-- =========================================================================
-- Project      : E-Commerce Sales & Logistics Analytics
-- Description  : Database creation and table schema setup for portfolio
-- =========================================================================

-- 1. Create and Select Database
DROP DATABASE IF EXISTS portfolio_ecommerce;
CREATE DATABASE portfolio_ecommerce;
USE portfolio_ecommerce;

-- 2. Create Main Table: ecommerce_sales
-- Adjusting data types to ensure accuracy for analysis (e.g., DECIMAL for currency)
DROP TABLE IF EXISTS ecommerce_sales;
CREATE TABLE ecommerce_sales (
    order_id VARCHAR(50) PRIMARY KEY,
    order_date DATE,
    order_month VARCHAR(10),       -- Format: YYYY-MM
    product_category VARCHAR(100),
    payment_method VARCHAR(50),    -- e.g., Card, COD, Wallet
    region VARCHAR(50),            -- e.g., West, North, East, South
    delivery_days INT,             -- Number of days taken for delivery
    customer_rating DECIMAL(3,1),  -- Rating scale (e.g., 1.0 to 5.0)
    discount DECIMAL(10,2),        -- Discount amount applied
    revenue DECIMAL(15,2)          -- Total transaction value
);

-- 3. (Optional) Create Indexes to optimize query performance
-- Creating indexes on frequently filtered/grouped columns
CREATE INDEX idx_region ON ecommerce_sales(region);
CREATE INDEX idx_order_month ON ecommerce_sales(order_month);
CREATE INDEX idx_product_category ON ecommerce_sales(product_category);

-- Note: Data was loaded directly using Python's SQLAlchemy engine to bypass 
-- local MySQL 'secure-file-priv' import limitations.