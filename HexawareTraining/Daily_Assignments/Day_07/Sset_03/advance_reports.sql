
USE retail_returns_db;

-- DAY 07 - SET 03
-- RETAIL RETURNS AND REFUNDS


-- ==========================================
-- TASK 1: TEN SQL REPORTING QUERIES
-- ==========================================

-- Query 1: Products with return rate above 10 percent

SELECT
    p.product_id,
    p.product_name,
    COUNT(DISTINCT s.sale_id) AS total_sales,
    COUNT(DISTINCT r.return_id) AS total_returns,
    ROUND(
        COUNT(DISTINCT r.return_id) * 100.0 /
        COUNT(DISTINCT s.sale_id), 2
    ) AS return_rate
FROM products p
JOIN sales s ON p.product_id = s.product_id
LEFT JOIN returns r ON s.sale_id = r.sale_id
GROUP BY p.product_id, p.product_name
HAVING return_rate > 10;


-- Query 2: Customers with returns but no refund

SELECT DISTINCT
    c.customer_id,
    c.customer_name
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
JOIN returns r ON s.sale_id = r.sale_id
WHERE NOT EXISTS (
    SELECT 1
    FROM refunds rf
    WHERE rf.return_id = r.return_id
);


-- Query 3: Store with the highest refund value

SELECT
    st.store_id,
    st.store_name,
    SUM(rf.refund_amount) AS total_refund
FROM stores st
JOIN sales s ON st.store_id = s.store_id
JOIN returns r ON s.sale_id = r.sale_id
JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY st.store_id, st.store_name
ORDER BY total_refund DESC
LIMIT 1;


-- Query 4: Employees and their managers

SELECT
    e.employee_id,
    e.employee_name,
    m.employee_name AS manager_name
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;


-- Query 5: Number of returns for each return reason

SELECT
    return_reason,
    COUNT(*) AS total_returns
FROM returns
GROUP BY return_reason
ORDER BY total_returns DESC;


-- Query 6: Monthly refund report

SELECT
    DATE_FORMAT(refund_date, '%Y-%m') AS refund_month,
    COUNT(*) AS total_refunds,
    SUM(refund_amount) AS total_refund_amount
FROM refunds
GROUP BY DATE_FORMAT(refund_date, '%Y-%m')
ORDER BY refund_month;


-- Query 7: Products with their total refund amount

SELECT
    p.product_id,
    p.product_name,
    COALESCE(SUM(rf.refund_amount), 0) AS total_refund
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
LEFT JOIN returns r ON s.sale_id = r.sale_id
LEFT JOIN refunds rf ON r.return_id = rf.return_id
GROUP BY p.product_id, p.product_name
ORDER BY total_refund DESC;


-- Query 8: Customers with the highest number of returns

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(r.return_id) AS total_returns
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
JOIN returns r ON s.sale_id = r.sale_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_returns DESC;


-- Query 9: Store-wise sales and return analysis

SELECT
    st.store_id,
    st.store_name,
    COUNT(DISTINCT s.sale_id) AS total_sales,
    COUNT(DISTINCT r.return_id) AS total_returns,
    ROUND(
        COUNT(DISTINCT r.return_id) * 100.0 /
        NULLIF(COUNT(DISTINCT s.sale_id), 0), 2
    ) AS return_rate
FROM stores st
LEFT JOIN sales s ON st.store_id = s.store_id
LEFT JOIN returns r ON s.sale_id = r.sale_id
GROUP BY st.store_id, st.store_name
ORDER BY return_rate DESC;


-- Query 10: Employee-wise sales and return performance

SELECT
    e.employee_id,
    e.employee_name,
    COUNT(DISTINCT s.sale_id) AS total_sales,
    COUNT(DISTINCT r.return_id) AS total_returns
FROM employees e
LEFT JOIN sales s ON e.employee_id = s.employee_id
LEFT JOIN returns r ON s.sale_id = r.sale_id
GROUP BY e.employee_id, e.employee_name
ORDER BY total_sales DESC;


-- ==========================================
-- TASK 2: NOT IN NULL PITFALL AND NOT EXISTS
-- ==========================================

-- Query 1: Demonstrating the NOT IN NULL pitfall

-- A NULL value in the subquery causes comparisons
-- using NOT IN to evaluate as UNKNOWN.

SELECT customer_id, customer_name
FROM customers
WHERE customer_id NOT IN (
    SELECT 1
    UNION
    SELECT NULL
);


-- Query 2: Correct solution using NOT EXISTS

-- Find customers who have returns without refunds.

SELECT DISTINCT
    c.customer_id,
    c.customer_name
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
JOIN returns r ON s.sale_id = r.sale_id
WHERE NOT EXISTS (
    SELECT 1
    FROM refunds rf
    WHERE rf.return_id = r.return_id
);


-- ==========================================
-- TASK 3: ANY AND ALL OPERATORS
-- ==========================================

-- Query 1: Stores having refunds greater than
-- ANY other store in the same region.

WITH store_refunds AS (
    SELECT
        st.store_id,
        st.store_name,
        st.region_id,
        COALESCE(SUM(rf.refund_amount), 0) AS total_refund
    FROM stores st
    LEFT JOIN sales s ON st.store_id = s.store_id
    LEFT JOIN returns r ON s.sale_id = r.sale_id
    LEFT JOIN refunds rf ON r.return_id = rf.return_id
    GROUP BY st.store_id, st.store_name, st.region_id
)
SELECT
    sr.store_id,
    sr.store_name,
    sr.total_refund,
    rg.region_name
FROM store_refunds sr
JOIN regions rg ON sr.region_id = rg.region_id
WHERE EXISTS (
    SELECT 1
    FROM stores other_store
    WHERE other_store.region_id = sr.region_id
      AND other_store.store_id <> sr.store_id
)
AND sr.total_refund > ANY (
    SELECT other.total_refund
    FROM store_refunds other
    WHERE other.region_id = sr.region_id
      AND other.store_id <> sr.store_id
);


-- Query 2: Stores having refunds greater than
-- ALL other stores in the same region.

WITH store_refunds AS (
    SELECT
        st.store_id,
        st.store_name,
        st.region_id,
        COALESCE(SUM(rf.refund_amount), 0) AS total_refund
    FROM stores st
    LEFT JOIN sales s ON st.store_id = s.store_id
    LEFT JOIN returns r ON s.sale_id = r.sale_id
    LEFT JOIN refunds rf ON r.return_id = rf.return_id
    GROUP BY st.store_id, st.store_name, st.region_id
)
SELECT
    sr.store_id,
    sr.store_name,
    sr.total_refund,
    rg.region_name
FROM store_refunds sr
JOIN regions rg ON sr.region_id = rg.region_id
WHERE EXISTS (
    SELECT 1
    FROM stores other_store
    WHERE other_store.region_id = sr.region_id
      AND other_store.store_id <> sr.store_id
)
AND sr.total_refund > ALL (
    SELECT other.total_refund
    FROM store_refunds other
    WHERE other.region_id = sr.region_id
      AND other.store_id <> sr.store_id
);


-- ==========================================
-- TASK 4: TWO NESTED SUBQUERIES
-- ==========================================

-- Query 1: Products with prices greater than
-- the average price of all products.

SELECT
    product_id,
    product_name,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);


-- Query 2: Customers whose total purchase value
-- is greater than the average customer spending.

SELECT
    c.customer_id,
    c.customer_name,
    SUM(s.quantity * p.price) AS total_spending
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
JOIN products p ON s.product_id = p.product_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(s.quantity * p.price) > (
    SELECT AVG(customer_spending)
    FROM (
        SELECT
            s2.customer_id,
            SUM(s2.quantity * p2.price) AS customer_spending
        FROM sales s2
        JOIN products p2 ON s2.product_id = p2.product_id
        GROUP BY s2.customer_id
    ) AS customer_totals
);
