
USE bank_loan_db;

-- DAY 07 - SET 02
-- BANK LOAN PORTFOLIO
-- Tasks 1 to 4


-- Additional columns for assignment requirements

ALTER TABLE loans
ADD COLUMN instalments_due INT NOT NULL DEFAULT 0;

UPDATE loans SET instalments_due = 8 WHERE loan_id = 101;
UPDATE loans SET instalments_due = 2 WHERE loan_id = 102;
UPDATE loans SET instalments_due = 5 WHERE loan_id = 103;
UPDATE loans SET instalments_due = 1 WHERE loan_id = 104;
UPDATE loans SET instalments_due = 5 WHERE loan_id = 105;
UPDATE loans SET instalments_due = 1 WHERE loan_id = 106;
UPDATE loans SET instalments_due = 5 WHERE loan_id = 107;
UPDATE loans SET instalments_due = 1 WHERE loan_id = 108;

-- Add borrower relationship to guarantors

ALTER TABLE guarantors
ADD COLUMN borrower_customer_id INT;

ALTER TABLE guarantors
ADD CONSTRAINT fk_borrower
FOREIGN KEY (borrower_customer_id)
REFERENCES customers(customer_id);

UPDATE guarantors SET borrower_customer_id = 1 WHERE guarantor_id = 1;
UPDATE guarantors SET borrower_customer_id = 2 WHERE guarantor_id = 2;
UPDATE guarantors SET borrower_customer_id = 3 WHERE guarantor_id = 3;
UPDATE guarantors SET borrower_customer_id = 4 WHERE guarantor_id = 4;


-- ==========================================
-- TASK 01 - TEN BUSINESS QUESTIONS USING JOINS
-- ==========================================

-- Query 1: Display loans with customer and branch details

SELECT
    l.loan_id,
    c.customer_name,
    b.branch_name,
    l.loan_amount
FROM loans l
INNER JOIN customers c
    ON l.customer_id = c.customer_id
INNER JOIN branches b
    ON l.branch_id = b.branch_id;


-- Query 2: Find customers having loans in more than one branch

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT l.branch_id) AS branch_count
FROM customers c
INNER JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT l.branch_id) > 1;


-- Query 3: Find loans with no repayment records

SELECT
    l.loan_id,
    c.customer_name,
    l.loan_amount
FROM loans l
INNER JOIN customers c
    ON l.customer_id = c.customer_id
LEFT JOIN repayments r
    ON l.loan_id = r.loan_id
WHERE r.repayment_id IS NULL;


-- Query 4: Display loans with repayment details

SELECT
    l.loan_id,
    c.customer_name,
    r.instalment_no,
    r.repayment_amount,
    r.repayment_date
FROM loans l
INNER JOIN customers c
    ON l.customer_id = c.customer_id
INNER JOIN repayments r
    ON l.loan_id = r.loan_id;


-- Query 5: Find branches that have no loans

SELECT
    b.branch_id,
    b.branch_name
FROM branches b
LEFT JOIN loans l
    ON b.branch_id = l.branch_id
WHERE l.loan_id IS NULL;


-- Query 6: Display all branches and their loan details

SELECT
    b.branch_name,
    l.loan_id,
    l.loan_amount
FROM branches b
LEFT JOIN loans l
    ON b.branch_id = l.branch_id;


-- Query 7: Display all customers and their loan details

SELECT
    c.customer_name,
    l.loan_id,
    l.loan_amount
FROM loans l
RIGHT JOIN customers c
    ON l.customer_id = c.customer_id;


-- Query 8: Find guarantors who are also borrowers
-- Using SELF JOIN on customers

SELECT
    g.customer_name AS guarantor_name,
    b.customer_name AS borrower_name,
    l.loan_id,
    l.loan_amount
FROM guarantors gt
INNER JOIN customers g
    ON gt.customer_id = g.customer_id
INNER JOIN customers b
    ON gt.borrower_customer_id = b.customer_id
INNER JOIN loans l
    ON g.customer_id = l.customer_id;


-- Query 9: Find loans overdue by more than three instalments

SELECT
    l.loan_id,
    c.customer_name,
    l.instalments_due,
    COUNT(r.repayment_id) AS paid_instalments,
    l.instalments_due - COUNT(r.repayment_id)
        AS overdue_instalments
FROM loans l
INNER JOIN customers c
    ON l.customer_id = c.customer_id
LEFT JOIN repayments r
    ON l.loan_id = r.loan_id
GROUP BY
    l.loan_id,
    c.customer_name,
    l.instalments_due
HAVING l.instalments_due - COUNT(r.repayment_id) > 3;


-- Query 10: Find customers who share the same city
-- Using SELF JOIN

SELECT
    c1.customer_name AS customer_1,
    c2.customer_name AS customer_2,
    c1.city
FROM customers c1
INNER JOIN customers c2
    ON c1.city = c2.city
   AND c1.customer_id < c2.customer_id;


-- ==========================================
-- TASK 02 - CORRELATED AND UNCORRELATED SUBQUERIES
-- ==========================================

-- Query 1: Correlated subquery
-- Find customers whose total loan exposure exceeds
-- the average customer exposure in the same branch

SELECT
    l.branch_id,
    c.customer_id,
    c.customer_name,
    SUM(l.loan_amount) AS total_exposure
FROM loans l
INNER JOIN customers c
    ON l.customer_id = c.customer_id
GROUP BY
    l.branch_id,
    c.customer_id,
    c.customer_name
HAVING SUM(l.loan_amount) >
(
    SELECT
        SUM(l2.loan_amount) / COUNT(DISTINCT l2.customer_id)
    FROM loans l2
    WHERE l2.branch_id = l.branch_id
);


-- Query 2: Uncorrelated subquery
-- Compare customer exposure with branch average exposure

SELECT
    ce.branch_id,
    ce.customer_id,
    ce.customer_name,
    ce.total_exposure,
    ba.average_exposure
FROM
(
    SELECT
        l.branch_id,
        c.customer_id,
        c.customer_name,
        SUM(l.loan_amount) AS total_exposure
    FROM loans l
    INNER JOIN customers c
        ON l.customer_id = c.customer_id
    GROUP BY
        l.branch_id,
        c.customer_id,
        c.customer_name
) ce
INNER JOIN
(
    SELECT
        branch_id,
        SUM(loan_amount) / COUNT(DISTINCT customer_id)
            AS average_exposure
    FROM loans
    GROUP BY branch_id
) ba
    ON ce.branch_id = ba.branch_id
WHERE ce.total_exposure > ba.average_exposure;


-- ==========================================
-- TASK 03 - EXISTS AND NOT EXISTS
-- ==========================================

-- Query 1: Find customers with loans but no repayment
-- in the last 60 days

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE EXISTS
(
    SELECT 1
    FROM loans l
    WHERE l.customer_id = c.customer_id
)
AND NOT EXISTS
(
    SELECT 1
    FROM loans l
    INNER JOIN repayments r
        ON l.loan_id = r.loan_id
    WHERE l.customer_id = c.customer_id
      AND r.repayment_date >= CURRENT_DATE - INTERVAL 60 DAY
);


-- Query 2: Find customers who have at least one
-- loan with a repayment in the last 60 days

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE EXISTS
(
    SELECT 1
    FROM loans l
    INNER JOIN repayments r
        ON l.loan_id = r.loan_id
    WHERE l.customer_id = c.customer_id
      AND r.repayment_date >= CURRENT_DATE - INTERVAL 60 DAY
);


-- ==========================================
-- TASK 04 - NESTED SUBQUERY
-- ==========================================

-- Find branches whose highest loan amount is greater
-- than the average of all branch maximum loan amounts

SELECT
    b.branch_id,
    b.branch_name,
    bm.maximum_loan
FROM branches b
INNER JOIN
(
    SELECT
        branch_id,
        MAX(loan_amount) AS maximum_loan
    FROM loans
    GROUP BY branch_id
) bm
    ON b.branch_id = bm.branch_id
WHERE bm.maximum_loan >
(
    SELECT AVG(branch_maximum)
    FROM
    (
        SELECT
            MAX(loan_amount) AS branch_maximum
        FROM loans
        GROUP BY branch_id
    ) branch_averages
);
