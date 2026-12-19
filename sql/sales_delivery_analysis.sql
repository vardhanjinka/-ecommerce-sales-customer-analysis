-- E-Commerce Delivery Performance Analysis

-- 1. Overall Delivery Performance

SELECT
    COUNT(*) AS total_delivered_orders,
    ROUND(AVG(delivery_days)::NUMERIC, 2) AS average_delivery_days,
    COUNT(*) FILTER (WHERE late_delivery = TRUE) AS late_deliveries,
    ROUND(
        COUNT(*) FILTER (WHERE late_delivery = TRUE) * 100.0 /
        COUNT(*), 2
    ) AS late_delivery_percentage
FROM delivery_analysis;


-- 2. On-Time vs Late Deliveries

SELECT
    CASE
        WHEN late_delivery = TRUE THEN 'Late Delivery'
        ELSE 'On-Time Delivery'
    END AS delivery_status,
    COUNT(*) AS total_orders
FROM delivery_analysis
GROUP BY late_delivery
ORDER BY total_orders DESC;