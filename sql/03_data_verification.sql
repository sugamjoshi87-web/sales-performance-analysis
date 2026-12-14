
-- =====================================================
-- PROJECT: Sales Performance Analysis
-- PURPOSE: Verify imported sales data
-- =====================================================

USE learning_db;

-- 1. Count total records
SELECT COUNT(*) AS total_records
FROM learning_db.sales_analysis;

-- 2. Display all records
SELECT *
FROM learning_db.sales_analysis;

-- 3. Check duplicate order IDs
SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM learning_db.sales_analysis
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 4. Check missing values
SELECT *
FROM learning_db.sales_analysis
WHERE order_id IS NULL
   OR customer_name IS NULL
   OR product IS NULL
   OR category IS NULL
   OR region IS NULL
   OR quantity IS NULL
   OR unit_price IS NULL
   OR order_date IS NULL;

-- 5. Check invalid quantity or price
SELECT *
FROM learning_db.sales_analysis
WHERE quantity <= 0
   OR unit_price <= 0;

-- 6. Check date range
SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date
FROM learning_db.sales_analysis;
