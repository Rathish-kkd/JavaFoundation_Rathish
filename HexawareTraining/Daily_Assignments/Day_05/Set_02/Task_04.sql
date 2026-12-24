
USE BankBranchDB;

-- Task 4.1: INSERT Records

INSERT INTO Customer (customer_name, address) VALUES
('Naveen Kumar', 'Coimbatore'),
('Sanjay R', 'Chennai'),
('Harini S', 'Madurai');

INSERT INTO Account
(account_number, account_type, balance, customer_id, branch_id, manager_id)
VALUES
('ACC1011', 'Savings', 35000.00, 1, 1, 1),
('ACC1012', 'Current', 65000.00, 2, 2, 2),
('ACC1013', 'Fixed Deposit', 120000.00, 3, 3, 3);

-- Display Inserted Records

SELECT * FROM Account;


-- Task 4.2: UPDATE Records

UPDATE Account
SET balance = 40000.00
WHERE account_number = 'ACC1011';

SELECT * FROM Account
WHERE account_number = 'ACC1011';


-- Task 4.3: DELETE Records

DELETE FROM Account
WHERE account_number = 'ACC1013';

SELECT * FROM Account;


-- Task 4.4: AND Operator

SELECT * FROM Account
WHERE balance > 30000 AND account_type = 'Savings';


-- Task 4.5: OR Operator

SELECT * FROM Account
WHERE account_type = 'Savings' OR account_type = 'Current';


-- Task 4.6: IN Operator

SELECT * FROM Account
WHERE account_type IN ('Savings', 'Current');


-- Task 4.7: BETWEEN Operator

SELECT * FROM Account
WHERE balance BETWEEN 20000 AND 70000;


-- Task 4.8: LIKE Operator

SELECT * FROM Customer
WHERE customer_name LIKE 'A%';


-- Task 4.9: Find Accounts Opened in the Last Quarter

-- Add account opening date column

ALTER TABLE Account
ADD COLUMN opening_date DATE;

-- Update opening dates

UPDATE Account SET opening_date = '2026-10-05'
WHERE account_number = 'ACC1001';

UPDATE Account SET opening_date = '2026-10-12'
WHERE account_number = 'ACC1002';

UPDATE Account SET opening_date = '2026-11-10'
WHERE account_number = 'ACC1004';

UPDATE Account SET opening_date = '2026-12-05'
WHERE account_number = 'ACC1005';

-- Retrieve accounts opened in the last quarter
-- with balance above 30000

SELECT * FROM Account
WHERE opening_date BETWEEN '2026-10-01' AND '2026-12-31'
AND balance > 30000;
