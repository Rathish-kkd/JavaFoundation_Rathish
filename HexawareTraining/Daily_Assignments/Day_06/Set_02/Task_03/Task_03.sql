
USE insurance_db;

-- DAY 06 - SET 02 - TASK 03
-- Find Products with Claim Ratio Above 60 Percent

SELECT
    pr.product_id,
    pr.product_name,
    SUM(p.premium) AS total_premium,
    COALESCE(SUM(cl.total_claims), 0) AS total_claims,
    ROUND(
        COALESCE(SUM(cl.total_claims), 0) * 100 /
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
) cl
    ON p.policy_id = cl.policy_id
GROUP BY
    pr.product_id,
    pr.product_name
HAVING
    claim_ratio > 60
ORDER BY claim_ratio DESC;
