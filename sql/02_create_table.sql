
-- =====================================================
-- PROJECT: Sales Performance Analysis
-- PURPOSE: Create sales analysis table
-- =====================================================

USE learning_db;

CREATE TABLE IF NOT EXISTS sales_analysis (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    product VARCHAR(100),
    category VARCHAR(50),
    region VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    order_date DATE
);

-- Check table structure
DESCRIBE sales_analysis;
