-- E-Commerce Payment Analysis

-- 1. Payment Method Analysis

SELECT
    payment_type,
    transactions,
    ROUND(total_payment::NUMERIC, 2) AS total_payment
FROM payment_analysis
ORDER BY total_payment DESC;


-- 2. Payment Method Revenue Percentage

SELECT
    payment_type,
    transactions,
    ROUND(total_payment::NUMERIC, 2) AS total_payment,
    ROUND(
        total_payment * 100.0 /
        SUM(total_payment) OVER (), 2
    ) AS payment_percentage
FROM payment_analysis
ORDER BY total_payment DESC;


-- 3. Most Popular Payment Method

SELECT
    payment_type,
    transactions
FROM payment_analysis
ORDER BY transactions DESC
LIMIT 1;