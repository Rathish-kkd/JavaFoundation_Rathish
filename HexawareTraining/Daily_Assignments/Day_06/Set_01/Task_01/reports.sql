USE classicmodels;

-- Query 1: Top 5 products by revenue
SELECT 
    p.productName,
    SUM(oi.quantityOrdered * oi.priceEach) AS total_revenue
FROM products p
JOIN order_items oi 
    ON p.productCode = oi.productCode
GROUP BY p.productCode, p.productName
ORDER BY total_revenue DESC
LIMIT 5;

-- Query 2: Month-wise sales

SELECT
    DATE_FORMAT(o.orderDate, '%Y-%m') AS sales_month,
    ROUND(SUM(oi.quantityOrdered * oi.priceEach), 2) AS monthly_sales
FROM orders o
JOIN order_items oi
    ON o.orderNumber = oi.orderNumber
GROUP BY DATE_FORMAT(o.orderDate, '%Y-%m')
ORDER BY sales_month;

-- Query 3: Customers with more than 3 orders

SELECT
    c.customerNumber,
    c.customerName,
    COUNT(o.orderNumber) AS total_orders
FROM customers c
JOIN orders o
    ON c.customerNumber = o.customerNumber
GROUP BY c.customerNumber, c.customerName
HAVING COUNT(o.orderNumber) > 3;

-- Query 4: Average basket value per city

SELECT
    c.city,
    ROUND(AVG(oi.order_total), 2) AS average_basket_value
FROM customers c
JOIN orders o
    ON c.customerNumber = o.customerNumber
JOIN (
    SELECT
        orderNumber,
        SUM(quantityOrdered * priceEach) AS order_total
    FROM order_items
    GROUP BY orderNumber
) oi
    ON o.orderNumber = oi.orderNumber
GROUP BY c.city
ORDER BY average_basket_value DESC;
-- Query 5: Orders without payment records

SELECT
    o.orderNumber,
    c.customerName,
    o.orderDate
FROM orders o
JOIN customers c
    ON o.customerNumber = c.customerNumber
LEFT JOIN payments p
    ON c.customerNumber = p.customerNumber
WHERE p.customerNumber IS NULL;

-- Query 6: Customers with no orders

SELECT
    c.customerNumber,
    c.customerName,
    c.city
FROM customers c
LEFT JOIN orders o
    ON c.customerNumber = o.customerNumber
WHERE o.orderNumber IS NULL;

-- Query 7: Product-category revenue share

SELECT
    p.productLine,
    ROUND(SUM(oi.quantityOrdered * oi.priceEach), 2) AS category_revenue,
    ROUND(
        SUM(oi.quantityOrdered * oi.priceEach) * 100 /
        (SELECT SUM(quantityOrdered * priceEach)
         FROM order_items),
        2
    ) AS revenue_percentage
FROM products p
JOIN order_items oi
    ON p.productCode = oi.productCode
GROUP BY p.productLine
ORDER BY category_revenue DESC;

-- Query 8: Day with the highest sales

SELECT
    DATE(o.orderDate) AS sales_date,
    ROUND(SUM(oi.quantityOrdered * oi.priceEach), 2) AS daily_sales
FROM orders o
JOIN order_items oi
    ON o.orderNumber = oi.orderNumber
GROUP BY DATE(o.orderDate)
ORDER BY daily_sales DESC
LIMIT 1;
