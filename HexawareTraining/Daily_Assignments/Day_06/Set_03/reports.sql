
USE telecom_db;

-- DAY 06 - SET 03 - TASK 01
-- Telecom Usage and Billing


-- Query 1: Total Call Minutes Per Plan

SELECT
    p.plan_name,
    SUM(cr.call_minutes) AS total_call_minutes
FROM plans p
JOIN subscribers s
    ON p.plan_id = s.plan_id
JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY p.plan_id, p.plan_name
ORDER BY total_call_minutes DESC;


-- Query 2: Subscribers Exceeding Their Data Limit

SELECT
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    p.data_limit,
    SUM(cr.data_used) AS total_data_used
FROM subscribers s
JOIN plans p
    ON s.plan_id = p.plan_id
JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    p.data_limit
HAVING SUM(cr.data_used) > p.data_limit;


-- Query 3: Month-wise Revenue

SELECT
    DATE_FORMAT(invoice_date, '%Y-%m') AS invoice_month,
    SUM(amount) AS total_revenue
FROM invoices
GROUP BY DATE_FORMAT(invoice_date, '%Y-%m')
ORDER BY invoice_month;


-- Query 4: Invoices Overdue by More Than 15 Days

SELECT
    invoice_id,
    subscriber_id,
    invoice_date,
    due_date,
    amount,
    DATEDIFF(CURDATE(), due_date) AS overdue_days
FROM invoices
WHERE payment_date IS NULL
    AND DATEDIFF(CURDATE(), due_date) > 15;


-- Query 5: Subscribers with No Usage

SELECT
    s.subscriber_id,
    s.subscriber_name,
    s.phone_number
FROM subscribers s
LEFT JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
WHERE cr.record_id IS NULL;


-- Query 6: ARPU by Circle

SELECT
    s.circle,
    ROUND(
        SUM(i.amount) / COUNT(DISTINCT s.subscriber_id),
        2
    ) AS arpu
FROM subscribers s
JOIN invoices i
    ON s.subscriber_id = i.subscriber_id
GROUP BY s.circle
ORDER BY arpu DESC;


-- Query 7: Plan Popularity

SELECT
    p.plan_name,
    COUNT(s.subscriber_id) AS total_subscribers
FROM plans p
LEFT JOIN subscribers s
    ON p.plan_id = s.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY total_subscribers DESC;


-- Query 8: Top 10 Data Consumers

SELECT
    s.subscriber_id,
    s.subscriber_name,
    SUM(cr.data_used) AS total_data_used
FROM subscribers s
JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY total_data_used DESC
LIMIT 10;


USE telecom_db;

-- DAY 06 - SET 03 - TASK 02
-- String and Date Functions


-- Query 1: Format Invoice Numbers

SELECT
    invoice_id,
    CONCAT(
        'INV-',
        SUBSTRING(
            CONCAT('00000', invoice_id),
            -5
        )
    ) AS formatted_invoice_number
FROM invoices;


-- Query 2: Calculate Days Remaining Until Due Date

SELECT
    invoice_id,
    due_date,
    DATEDIFF(due_date, CURDATE()) AS days_remaining
FROM invoices;


-- Query 3: Display Invoice Due-Date Status

SELECT
    invoice_id,
    due_date,
    payment_date,
    CASE
        WHEN payment_date IS NOT NULL THEN 'Paid'
        WHEN due_date < CURDATE() THEN 'Overdue'
        WHEN due_date = CURDATE() THEN 'Due Today'
        ELSE 'Pending'
    END AS due_date_status
FROM invoices;


-- Query 4: Calculate Overdue Days

SELECT
    invoice_id,
    due_date,
    DATEDIFF(CURDATE(), due_date) AS overdue_days
FROM invoices
WHERE payment_date IS NULL
    AND due_date < CURDATE();


-- Query 5: Display Formatted Invoice Details

SELECT
    CONCAT(
        'INV-',
        SUBSTRING(CONCAT('00000', invoice_id), -5)
    ) AS invoice_number,
    subscriber_id,
    CONCAT('Rs. ', amount) AS invoice_amount,
    due_date,
    CASE
        WHEN payment_date IS NOT NULL THEN 'Paid'
        WHEN due_date < CURDATE() THEN 'Overdue'
        ELSE 'Pending'
    END AS payment_status
FROM invoices;

