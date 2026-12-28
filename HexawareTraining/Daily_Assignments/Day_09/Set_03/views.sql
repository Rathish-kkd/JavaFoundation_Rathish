-- Day 9 - Set 3: Telecom Low-Balance Follow-up
-- Task 1: Create Views

CREATE DATABASE IF NOT EXISTS TelecomDB;
USE TelecomDB;

-- Create subscribers table
CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_name VARCHAR(100) NOT NULL,
    mobile_number VARCHAR(15) NOT NULL,
    subscriber_type ENUM('Prepaid', 'Postpaid') NOT NULL,
    balance DECIMAL(10,2) DEFAULT 0,
    plan_id INT,
    validity_end DATE,
    email VARCHAR(100)
);

-- Create recharge plans table
CREATE TABLE recharge_plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    validity_days INT NOT NULL
);

-- Create recharge history table
CREATE TABLE recharge_history (
    recharge_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT NOT NULL,
    plan_id INT NOT NULL,
    recharge_amount DECIMAL(10,2) NOT NULL,
    recharge_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id),
    FOREIGN KEY (plan_id) REFERENCES recharge_plans(plan_id)
);

-- Insert sample recharge plans
INSERT INTO recharge_plans VALUES
(101, 'Basic Plan', 99.00, 14),
(102, 'Standard Plan', 199.00, 28),
(103, 'Premium Plan', 299.00, 56),
(104, 'Unlimited Plan', 499.00, 84);

-- Insert sample subscribers
INSERT INTO subscribers
(subscriber_name, mobile_number, subscriber_type, balance, plan_id, validity_end, email)
VALUES
('Arun Kumar', '9876543210', 'Prepaid', 25.00, 101, '2027-01-05', 'arun@gmail.com'),
('Priya S', '9876543211', 'Prepaid', 120.00, 102, '2027-01-15', 'priya@gmail.com'),
('Karthik R', '9876543212', 'Postpaid', 0.00, 103, '2027-01-20', 'karthik@gmail.com'),
('Divya M', '9876543213', 'Prepaid', 40.00, 101, '2027-01-10', 'divya@gmail.com'),
('Rahul P', '9876543214', 'Postpaid', 0.00, 104, '2027-01-25', 'rahul@gmail.com'),
('Sneha V', '9876543215', 'Prepaid', 75.00, 102, '2027-01-18', 'sneha@gmail.com'),
('Vijay K', '9876543216', 'Prepaid', 15.00, 103, '2027-01-08', 'vijay@gmail.com'),
('Meena R', '9876543217', 'Prepaid', 200.00, 104, '2027-02-15', 'meena@gmail.com');

-- View 1: Prepaid subscribers
-- Hides postpaid users and sensitive information such as email.
CREATE OR REPLACE VIEW vw_prepaid_subscribers AS
SELECT
    subscriber_id,
    subscriber_name,
    mobile_number,
    balance,
    plan_id,
    validity_end
FROM subscribers
WHERE subscriber_type = 'Prepaid';

-- View 2: Recharge summary
CREATE OR REPLACE VIEW vw_recharge_summary AS
SELECT
    s.subscriber_id,
    s.subscriber_name,
    COUNT(r.recharge_id) AS total_recharges,
    COALESCE(SUM(r.recharge_amount), 0) AS total_recharge_amount
FROM subscribers s
LEFT JOIN recharge_history r
    ON s.subscriber_id = r.subscriber_id
WHERE s.subscriber_type = 'Prepaid'
GROUP BY s.subscriber_id, s.subscriber_name;

-- Verification
SELECT * FROM vw_prepaid_subscribers;

SELECT * FROM vw_recharge_summary;
