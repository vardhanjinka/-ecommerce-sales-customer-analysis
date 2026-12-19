-- E-Commerce Customer Analysis

-- 1. Top 10 Customers by Spending

SELECT
    customer_unique_id,
    customer_city,
    customer_state,
    total_orders,
    ROUND(total_spent::NUMERIC, 2) AS total_spent
FROM customer_analysis
ORDER BY total_spent DESC
LIMIT 10;


-- 2. Repeat Customer Analysis

SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE total_orders > 1) AS repeat_customers,
    ROUND(
        COUNT(*) FILTER (WHERE total_orders > 1) * 100.0 /
        COUNT(*), 2
    ) AS repeat_customer_percentage
FROM customer_analysis;


-- 3. Average Customer Spending

SELECT
    ROUND(AVG(total_spent)::NUMERIC, 2) AS average_spending
FROM customer_analysis;


-- 4. Customer Segmentation

SELECT
    CASE
        WHEN total_spent >= 1000 THEN 'High Value'
        WHEN total_spent >= 500 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment,
    COUNT(*) AS customer_count,
    ROUND(SUM(total_spent)::NUMERIC, 2) AS total_spending,
    ROUND(AVG(total_spent)::NUMERIC, 2) AS average_spending
FROM customer_analysis
GROUP BY customer_segment
ORDER BY total_spending DESC;