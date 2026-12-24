
USE insurance_db;

-- DAY 06 - SET 02 - TASK 04
-- Demonstrating INNER JOIN, LEFT JOIN and CROSS JOIN


-- Query 1: INNER JOIN - Policies with Customer Details

SELECT
    p.policy_id,
    c.customer_name,
    p.premium,
    p.status
FROM policies p
INNER JOIN customers c
    ON p.customer_id = c.customer_id;


-- Query 2: LEFT JOIN - All Customers and Their Policies

SELECT
    c.customer_id,
    c.customer_name,
    p.policy_id,
    p.premium
FROM customers c
LEFT JOIN policies p
    ON c.customer_id = p.customer_id
ORDER BY c.customer_id;


-- Query 3: LEFT JOIN - Policies Without Claims

SELECT
    p.policy_id,
    p.premium,
    cl.claim_id,
    cl.claim_amount
FROM policies p
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL;


-- Query 4: INNER JOIN - Product-wise Policy Details

SELECT
    pr.product_name,
    COUNT(p.policy_id) AS total_policies,
    SUM(p.premium) AS total_premium
FROM products pr
INNER JOIN policies p
    ON pr.product_id = p.product_id
GROUP BY pr.product_id, pr.product_name;


-- Query 5: CROSS JOIN - Customer and Product Combinations

SELECT
    c.customer_name,
    pr.product_name
FROM customers c
CROSS JOIN products pr
ORDER BY c.customer_name, pr.product_name;
