-- E-Commerce Sales Analysis
-- Monthly Sales Performance

SELECT
    order_month,
    total_orders
FROM monthly_orders
ORDER BY order_month;


-- Top 5 Months by Order Volume

SELECT
    order_month,
    total_orders
FROM monthly_orders
ORDER BY total_orders DESC
LIMIT 5;