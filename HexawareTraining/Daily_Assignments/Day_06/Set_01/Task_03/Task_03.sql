USE classicmodels;

-- DAY 06 - SET 01 - TASK 03
-- Demonstrating NULL behaviour

SELECT
    COUNT(*) AS total_records,
    COUNT(shippedDate) AS non_null_shipped_dates,
    COUNT(*) - COUNT(shippedDate) AS null_shipped_dates,
    SUM(creditLimit) AS total_credit_limit,
    AVG(creditLimit) AS average_credit_limit
FROM customers
LEFT JOIN orders
    ON customers.customerNumber = orders.customerNumber;
