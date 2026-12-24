
USE BankBranchDB;

-- Insert Customer Records
INSERT INTO Customer (customer_name, address) VALUES
('Arun Kumar', 'Coimbatore'),
('Ravi Kumar', 'Chennai'),
('Priya Sharma', 'Bangalore'),
('Karthik Raj', 'Madurai'),
('Divya S', 'Salem'),
('Vijay M', 'Erode'),
('Anitha R', 'Trichy'),
('Suresh P', 'Tiruppur'),
('Meena K', 'Chennai'),
('Rahul S', 'Coimbatore');

-- Insert Branch Records
INSERT INTO Branch (branch_name, branch_address) VALUES
('Coimbatore Main', 'Coimbatore'),
('Chennai Central', 'Chennai'),
('Bangalore Branch', 'Bangalore'),
('Madurai Branch', 'Madurai'),
('Salem Branch', 'Salem'),
('Erode Branch', 'Erode'),
('Trichy Branch', 'Trichy'),
('Tiruppur Branch', 'Tiruppur'),
('Chennai South', 'Chennai'),
('Coimbatore North', 'Coimbatore');

-- Insert Relationship Manager Records
INSERT INTO RelationshipManager (manager_name, branch_id) VALUES
('Manoj', 1),
('Sathish', 2),
('Priya', 3),
('Kumar', 4),
('Divya', 5),
('Ramesh', 6),
('Anu', 7),
('Vikram', 8),
('Deepa', 9),
('Arun', 10);

-- Insert Account Records
INSERT INTO Account (account_number, account_type, balance, customer_id, branch_id, manager_id) VALUES
('ACC1001', 'Savings', 25000.00, 1, 1, 1),
('ACC1002', 'Current', 50000.00, 2, 2, 2),
('ACC1003', 'Fixed Deposit', 100000.00, 3, 3, 3),
('ACC1004', 'Savings', 15000.00, 4, 4, 4),
('ACC1005', 'Current', 75000.00, 5, 5, 5),
('ACC1006', 'Savings', 30000.00, 6, 6, 6),
('ACC1007', 'Fixed Deposit', 120000.00, 7, 7, 7),
('ACC1008', 'Current', 45000.00, 8, 8, 8),
('ACC1009', 'Savings', 20000.00, 9, 9, 9),
('ACC1010', 'Fixed Deposit', 90000.00, 10, 10, 10);
