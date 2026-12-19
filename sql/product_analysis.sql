-- E-Commerce Product Performance Analysis

-- 1. Top 10 Product Categories by Revenue

SELECT
    product_category_name,
    ROUND(total_revenue::NUMERIC, 2) AS total_revenue,
    total_items,
    ROUND(revenue_percentage::NUMERIC, 2) AS revenue_percentage
FROM category_performance
ORDER BY total_revenue DESC
LIMIT 10;


-- 2. Top 5 Product Categories by Revenue

SELECT
    product_category_name,
    ROUND(total_revenue::NUMERIC, 2) AS total_revenue
FROM category_performance
ORDER BY total_revenue DESC
LIMIT 5;