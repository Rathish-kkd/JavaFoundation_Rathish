
USE classicmodels;

-- DAY 06 - SET 01 - TASK 02
-- String, Date and Mathematical Functions

SELECT
    c.customerNumber,
    UPPER(c.customerName) AS customer_name,
    CONCAT(c.contactFirstName, ' ', c.contactLastName) AS contact_person,
    c.city,
    c.country,
    o.orderNumber,
    DATE_FORMAT(o.orderDate, '%d-%m-%Y') AS order_date,
    DATEDIFF(o.shippedDate, o.orderDate) AS delivery_days,
    ROUND(c.creditLimit, 2) AS credit_limit
FROM customers c
JOIN orders o
    ON c.customerNumber = o.customerNumber
ORDER BY c.customerName;
