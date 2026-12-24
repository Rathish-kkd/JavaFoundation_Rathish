
USE insurance_db;

-- DAY 06 - SET 02 - TASK 01
-- Insurance Policy Reporting

-- Query 1: Policies expiring in the next 30 days

SELECT
    policy_id,
    customer_id,
    expiry_date,
    premium
FROM policies
WHERE expiry_date BETWEEN CURDATE()
    AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
    AND status = 'Active'
ORDER BY expiry_date;


-- Query 2: Premium per product

SELECT
    pr.product_name,
    SUM(p.premium) AS total_premium
FROM products pr
JOIN policies p
    ON pr.product_id = p.product_id
GROUP BY pr.product_id, pr.product_name
ORDER BY total_premium DESC;


-- Query 3: Customers with more than one active policy

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(p.policy_id) AS total_policies
FROM customers c
JOIN policies p
    ON c.customer_id = p.customer_id
WHERE p.status = 'Active'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(p.policy_id) > 1;


-- Query 4: Claim ratio per product

SELECT
    pr.product_name,
    SUM(p.premium) AS total_premium,
    SUM(COALESCE(ct.total_claims, 0)) AS total_claims,
    ROUND(
        SUM(COALESCE(ct.total_claims, 0)) * 100 /
        NULLIF(SUM(p.premium), 0),
        2
    ) AS claim_ratio
FROM products pr
JOIN policies p
    ON pr.product_id = p.product_id
LEFT JOIN (
    SELECT
        policy_id,
        SUM(claim_amount) AS total_claims
    FROM claims
    GROUP BY policy_id
) ct
    ON p.policy_id = ct.policy_id
GROUP BY pr.product_id, pr.product_name
ORDER BY claim_ratio DESC;


-- Query 5: Policies without claims

SELECT
    p.policy_id,
    c.customer_name,
    pr.product_name,
    p.premium
FROM policies p
JOIN customers c
    ON p.customer_id = c.customer_id
JOIN products pr
    ON p.product_id = pr.product_id
LEFT JOIN claims cl
    ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL
ORDER BY p.policy_id;


-- Query 6: Average premium by age band

SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE()) < 30
            THEN 'Below 30'
        WHEN TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE()) BETWEEN 30 AND 49
            THEN '30-49'
        ELSE '50 and above'
    END AS age_band,
    ROUND(AVG(p.premium), 2) AS average_premium
FROM customers c
JOIN policies p
    ON c.customer_id = p.customer_id
GROUP BY age_band
ORDER BY age_band;


-- Query 7: Monthly new policies

SELECT
    DATE_FORMAT(start_date, '%Y-%m') AS policy_month,
    COUNT(policy_id) AS total_new_policies
FROM policies
GROUP BY DATE_FORMAT(start_date, '%Y-%m')
ORDER BY policy_month;


-- Query 8: Top 5 agents by premium

SELECT
    a.agent_id,
    a.agent_name,
    SUM(p.premium) AS total_premium
FROM agents a
JOIN policies p
    ON a.agent_id = p.agent_id
GROUP BY a.agent_id, a.agent_name
ORDER BY total_premium DESC
LIMIT 5;
