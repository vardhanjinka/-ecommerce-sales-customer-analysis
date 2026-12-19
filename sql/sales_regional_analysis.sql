-- E-Commerce Regional Customer Analysis

-- 1. Top 10 States by Customer Orders

SELECT
    customer_state,
    SUM(total_customers) AS total_customers,
    SUM(total_orders) AS total_orders
FROM regional_analysis
GROUP BY customer_state
ORDER BY total_orders DESC
LIMIT 10;


-- 2. Customer Order Contribution by State

SELECT
    customer_state,
    SUM(total_orders) AS total_orders,
    ROUND(
        SUM(total_orders) * 100.0 /
        (SELECT SUM(total_orders) FROM regional_analysis),
        2
    ) AS order_percentage
FROM regional_analysis
GROUP BY customer_state
ORDER BY total_orders DESC
LIMIT 10;