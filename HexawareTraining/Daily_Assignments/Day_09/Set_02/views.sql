
-- =====================================================
-- DAY 09 - SET 02: INSURANCE PREMIUM PROCESSING
-- FILE: views.sql
-- =====================================================

-- =====================================================
-- 1. CREATE DATABASE
-- =====================================================

CREATE DATABASE IF NOT EXISTS InsurancePremiumProcessing;

USE InsurancePremiumProcessing;


-- =====================================================
-- 2. CREATE CUSTOMERS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(200)
);


-- =====================================================
-- 3. CREATE POLICIES TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS policies (
    policy_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    policy_type VARCHAR(50),
    premium_amount DECIMAL(10,2),
    coverage_amount DECIMAL(12,2),
    start_date DATE,
    renewal_date DATE,
    policy_status VARCHAR(20) DEFAULT 'ACTIVE',
    payment_status VARCHAR(20) DEFAULT 'PAID',
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);


-- =====================================================
-- 4. INSERT SAMPLE CUSTOMER DATA
-- =====================================================

INSERT INTO customers
(customer_id, customer_name, email, phone, address)
VALUES
(1, 'Arun Kumar', 'arun@gmail.com', '9876543210',
 'Coimbatore'),

(2, 'Priya Sharma', 'priya@gmail.com', '9876543211',
 'Chennai'),

(3, 'Rahul Kumar', 'rahul@gmail.com', '9876543212',
 'Madurai'),

(4, 'Divya Raj', 'divya@gmail.com', '9876543213',
 'Salem'),

(5, 'Karthik S', 'karthik@gmail.com', '9876543214',
 'Erode');


-- =====================================================
-- 5. INSERT SAMPLE POLICY DATA
-- =====================================================

INSERT INTO policies
(policy_id, customer_id, policy_type, premium_amount,
 coverage_amount, start_date, renewal_date,
 policy_status, payment_status)
VALUES

(101, 1, 'Health Insurance', 12000, 500000,
 '2025-01-10', DATE_ADD(CURDATE(), INTERVAL 10 DAY),
 'ACTIVE', 'PAID'),

(102, 2, 'Life Insurance', 15000, 1000000,
 '2025-02-15', DATE_ADD(CURDATE(), INTERVAL 20 DAY),
 'ACTIVE', 'PAID'),

(103, 3, 'Vehicle Insurance', 8000, 300000,
 '2025-03-01', DATE_ADD(CURDATE(), INTERVAL 45 DAY),
 'ACTIVE', 'PAID'),

(104, 4, 'Health Insurance', 10000, 400000,
 '2025-04-12', DATE_ADD(CURDATE(), INTERVAL 5 DAY),
 'ACTIVE', 'PAID'),

(105, 5, 'Life Insurance', 18000, 1500000,
 '2025-05-20', DATE_SUB(CURDATE(), INTERVAL 5 DAY),
 'ACTIVE', 'PENDING');


-- =====================================================
-- TASK 1: CREATE POLICY DUE VIEW
-- =====================================================

-- This view displays policies that are due for renewal
-- within the next 30 days.
--
-- Customer details are included for reference.
-- Sensitive information such as phone, address and
-- coverage amount is excluded.

CREATE OR REPLACE VIEW vw_policy_due AS
SELECT
    p.policy_id,
    c.customer_id,
    c.customer_name,
    c.email,
    p.policy_type,
    p.premium_amount,
    p.renewal_date,
    p.policy_status
FROM policies p
JOIN customers c
    ON p.customer_id = c.customer_id
WHERE p.renewal_date BETWEEN CURDATE()
                         AND DATE_ADD(CURDATE(), INTERVAL 30 DAY);


-- =====================================================
-- 6. VERIFY POLICY DUE VIEW
-- =====================================================

SELECT * FROM vw_policy_due;


-- =====================================================
-- 7. VERIFY UPCOMING RENEWAL POLICIES
-- =====================================================

SELECT
    policy_id,
    customer_name,
    policy_type,
    renewal_date
FROM vw_policy_due
ORDER BY renewal_date;


-- =====================================================
-- 8. VERIFY ALL CUSTOMER AND POLICY RECORDS
-- =====================================================

SELECT * FROM customers;

SELECT * FROM policies;


-- =====================================================
-- END OF views.sql
-- =====================================================
