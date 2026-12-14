
-- =====================================================
-- PROJECT: Sales Performance Analysis
-- DATABASE: learning_db
-- PURPOSE: Analyze sales performance using MySQL
-- =====================================================


-- 1. OVERALL SALES PERFORMANCE

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(quantity * unit_price) AS total_revenue,
    ROUND(
        SUM(quantity * unit_price) / COUNT(DISTINCT order_id), 2
    ) AS average_order_value,
    MAX(quantity * unit_price) AS highest_order_value,
    MIN(quantity * unit_price) AS lowest_order_value
FROM learning_db.sales_analysis;


-- 2. REVENUE BY CATEGORY

SELECT
    category,
    SUM(quantity * unit_price) AS total_revenue,
    SUM(quantity) AS total_units_sold,
    COUNT(*) AS total_orders
FROM learning_db.sales_analysis
GROUP BY category
ORDER BY total_revenue DESC;


-- 3. REVENUE BY PRODUCT

SELECT
    product,
    SUM(quantity) AS total_quantity_sold,
    SUM(quantity * unit_price) AS total_revenue,
    COUNT(*) AS total_orders
FROM learning_db.sales_analysis
GROUP BY product
ORDER BY total_revenue DESC;


-- 4. REVENUE BY REGION

SELECT
    region,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_sold,
    SUM(quantity * unit_price) AS total_revenue
FROM learning_db.sales_analysis
GROUP BY region
ORDER BY total_revenue DESC;


-- 5. MONTHLY REVENUE ANALYSIS

SELECT
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    COUNT(*) AS total_orders,
    SUM(quantity * unit_price) AS monthly_revenue
FROM learning_db.sales_analysis
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY month_number;


-- 6. TOP 5 CUSTOMERS BY REVENUE

SELECT
    customer_name,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_units_purchased,
    SUM(quantity * unit_price) AS total_revenue
FROM learning_db.sales_analysis
GROUP BY customer_name
ORDER BY total_revenue DESC
LIMIT 5;


-- 7. PRODUCT REVENUE RANKING

SELECT
    product,
    SUM(quantity * unit_price) AS total_revenue,
    DENSE_RANK() OVER (
        ORDER BY SUM(quantity * unit_price) DESC
    ) AS revenue_rank
FROM learning_db.sales_analysis
GROUP BY product
ORDER BY revenue_rank;


-- 8. HIGHEST-REVENUE PRODUCT IN EACH CATEGORY

WITH product_revenue AS (
    SELECT
        category,
        product,
        SUM(quantity * unit_price) AS total_revenue
    FROM learning_db.sales_analysis
    GROUP BY category, product
),
ranked_products AS (
    SELECT
        category,
        product,
        total_revenue,
        RANK() OVER (
            PARTITION BY category
            ORDER BY total_revenue DESC
        ) AS product_rank
    FROM product_revenue
)
SELECT
    category,
    product,
    total_revenue
FROM ranked_products
WHERE product_rank = 1
ORDER BY category;


-- 9. MONTH-OVER-MONTH REVENUE GROWTH

WITH monthly_sales AS (
    SELECT
        MONTH(order_date) AS month_number,
        MONTHNAME(order_date) AS month_name,
        SUM(quantity * unit_price) AS monthly_revenue
    FROM learning_db.sales_analysis
    GROUP BY MONTH(order_date), MONTHNAME(order_date)
),
revenue_with_lag AS (
    SELECT
        month_number,
        month_name,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY month_number
        ) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    month_name,
    monthly_revenue,
    previous_month_revenue,
    monthly_revenue - previous_month_revenue AS revenue_difference,
    ROUND(
        (monthly_revenue - previous_month_revenue)
        / previous_month_revenue * 100, 2
    ) AS growth_percentage
FROM revenue_with_lag
ORDER BY month_number;
