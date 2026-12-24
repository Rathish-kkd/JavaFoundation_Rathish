
USE insurance_db;

-- DAY 06 - SET 02 - TASK 02
-- Date, Conditional and String Functions

-- Query 1: Calculate policy expiry date after 30 days

SELECT
    policy_id,
    expiry_date,
    DATE_ADD(expiry_date, INTERVAL 30 DAY) AS extended_expiry_date
FROM policies;


-- Query 2: Calculate remaining days until policy expiry

SELECT
    policy_id,
    expiry_date,
    DATEDIFF(expiry_date, CURDATE()) AS remaining_days
FROM policies
ORDER BY remaining_days;


-- Query 3: Create age bands using CASE

SELECT
    c.customer_id,
    c.customer_name,
    TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE()) AS age,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE()) < 30
            THEN 'Below 30'
        WHEN TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE()) BETWEEN 30 AND 49
            THEN '30-49'
        ELSE '50 and above'
    END AS age_band
FROM customers c;


-- Query 4: Create masked policy numbers using CONCAT and SUBSTRING

SELECT
    policy_id,
    CONCAT(
        'POL-****',
        SUBSTRING(CAST(policy_id AS CHAR), -3)
    ) AS masked_policy_number
FROM policies;


-- Query 5: Display policy expiry status using CASE and DATEDIFF

SELECT
    policy_id,
    expiry_date,
    CASE
        WHEN expiry_date < CURDATE() THEN 'Expired'
        WHEN DATEDIFF(expiry_date, CURDATE()) <= 30
            THEN 'Expiring Soon'
        ELSE 'Active'
    END AS expiry_status
FROM policies;


-- Query 6: Display customer policy details with formatted policy number

SELECT
    CONCAT(c.customer_name, ' - ', pr.product_name) AS customer_policy,
    CONCAT(
        'POL-****',
        SUBSTRING(CAST(p.policy_id AS CHAR), -3)
    ) AS masked_policy_number,
    p.expiry_date
FROM policies p
JOIN customers c
    ON p.customer_id = c.customer_id
JOIN products pr
    ON p.product_id = pr.product_id;
