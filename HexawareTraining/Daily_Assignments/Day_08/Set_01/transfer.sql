
-- =====================================================
-- DAY 8 - SET 1: BANK FUNDS TRANSFER
-- Database: BankFundsTransfer
-- MySQL Version: 8.4 LTS
-- Tasks 1, 2 and 3
-- =====================================================

CREATE DATABASE IF NOT EXISTS BankFundsTransfer;
USE BankFundsTransfer;

-- =====================================================
-- DATABASE AND TABLE CREATION
-- =====================================================

CREATE TABLE IF NOT EXISTS accounts (
    AccountID INT PRIMARY KEY,
    AccountHolder VARCHAR(100) NOT NULL,
    Balance DECIMAL(12,2) NOT NULL,
    AccountStatus VARCHAR(20) DEFAULT 'ACTIVE'
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS account_transactions (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY,
    AccountID INT NOT NULL,
    TransactionType VARCHAR(20) NOT NULL,
    Amount DECIMAL(12,2) NOT NULL,
    BalanceAfter DECIMAL(12,2) NOT NULL,
    TransactionDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (AccountID)
        REFERENCES accounts(AccountID)
) ENGINE = InnoDB;

-- Insert sample accounts
-- Run this setup on a fresh database.

INSERT INTO accounts
(AccountID, AccountHolder, Balance, AccountStatus)
VALUES
(101, 'Rathish', 10000.00, 'ACTIVE'),
(102, 'Customer B', 5000.00, 'ACTIVE'),
(103, 'Customer C', 3000.00, 'INACTIVE')
ON DUPLICATE KEY UPDATE
    AccountHolder = VALUES(AccountHolder);

-- Verify sample accounts
SELECT * FROM accounts;


-- =====================================================
-- TASK 1: FUNDS TRANSFER USING TRANSACTIONS
-- Transfer 2000 from Account 101 to Account 102
-- =====================================================

DROP PROCEDURE IF EXISTS TransferFunds;

DELIMITER //

CREATE PROCEDURE TransferFunds(
    IN p_sender_id INT,
    IN p_receiver_id INT,
    IN p_amount DECIMAL(12,2)
)
BEGIN
    DECLARE v_sender_balance DECIMAL(12,2);
    DECLARE v_sender_status VARCHAR(20);
    DECLARE v_receiver_status VARCHAR(20);
    DECLARE v_count INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Validate account existence
    SELECT COUNT(*) INTO v_count
    FROM accounts
    WHERE AccountID IN (p_sender_id, p_receiver_id);

    IF v_count <> 2 OR p_sender_id = p_receiver_id THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid sender or receiver account';
    END IF;

    -- Lock and validate sender account
    SELECT Balance, AccountStatus
    INTO v_sender_balance, v_sender_status
    FROM accounts
    WHERE AccountID = p_sender_id
    FOR UPDATE;

    -- Lock and validate receiver account
    SELECT AccountStatus
    INTO v_receiver_status
    FROM accounts
    WHERE AccountID = p_receiver_id
    FOR UPDATE;

    IF p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Transfer amount must be positive';
    END IF;

    IF v_sender_status <> 'ACTIVE'
       OR v_receiver_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Both accounts must be active';
    END IF;

    IF v_sender_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient balance';
    END IF;

    -- Debit sender
    UPDATE accounts
    SET Balance = Balance - p_amount
    WHERE AccountID = p_sender_id;

    -- Credit receiver
    UPDATE accounts
    SET Balance = Balance + p_amount
    WHERE AccountID = p_receiver_id;

    -- Record debit transaction
    SELECT Balance INTO v_sender_balance
    FROM accounts
    WHERE AccountID = p_sender_id;

    INSERT INTO account_transactions
    (AccountID, TransactionType, Amount, BalanceAfter)
    VALUES
    (p_sender_id, 'DEBIT', p_amount, v_sender_balance);

    -- Record credit transaction
    SELECT Balance INTO v_sender_balance
    FROM accounts
    WHERE AccountID = p_receiver_id;

    INSERT INTO account_transactions
    (AccountID, TransactionType, Amount, BalanceAfter)
    VALUES
    (p_receiver_id, 'CREDIT', p_amount, v_sender_balance);

    COMMIT;
END //

DELIMITER ;

-- Execute successful transfer
CALL TransferFunds(101, 102, 2000.00);

-- Verify balances and transaction history
SELECT * FROM accounts;
SELECT * FROM account_transactions;


-- =====================================================
-- TASK 2: DELIBERATE FAILURE AND ROLLBACK
-- Debit occurs, followed by a deliberate error.
-- The rollback must restore the original balance.
-- =====================================================

DROP PROCEDURE IF EXISTS TestRollback;

DELIMITER //

CREATE PROCEDURE TestRollback()
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Transaction rolled back successfully'
        AS Rollback_Status;
    END;

    START TRANSACTION;

    -- Debit sender
    UPDATE accounts
    SET Balance = Balance - 1000
    WHERE AccountID = 101
      AND AccountStatus = 'ACTIVE'
      AND Balance >= 1000;

    IF ROW_COUNT() <> 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Debit failed';
    END IF;

    -- Deliberately generate an error
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Deliberate failure for rollback testing';

    -- This statement will not execute
    UPDATE accounts
    SET Balance = Balance + 1000
    WHERE AccountID = 102;

    COMMIT;
END //

DELIMITER ;

-- Execute rollback demonstration
CALL TestRollback();

-- Verify that balances remain unchanged
SELECT AccountID, AccountHolder, Balance
FROM accounts;


-- =====================================================
-- TASK 3: SAVEPOINT AND PARTIAL ROLLBACK
-- Transfer 1000 and attempt to post a 50 fee.
-- Rollback only the fee operation.
-- =====================================================

START TRANSACTION;

-- Debit sender
UPDATE accounts
SET Balance = Balance - 1000
WHERE AccountID = 101
  AND AccountStatus = 'ACTIVE'
  AND Balance >= 1000;

-- Credit receiver
UPDATE accounts
SET Balance = Balance + 1000
WHERE AccountID = 102
  AND AccountStatus = 'ACTIVE';

-- Record successful transfer
INSERT INTO account_transactions
(AccountID, TransactionType, Amount, BalanceAfter)
SELECT AccountID, 'DEBIT', 1000.00, Balance
FROM accounts
WHERE AccountID = 101;

INSERT INTO account_transactions
(AccountID, TransactionType, Amount, BalanceAfter)
SELECT AccountID, 'CREDIT', 1000.00, Balance
FROM accounts
WHERE AccountID = 102;

-- Create savepoint after transfer
SAVEPOINT transfer_completed;

-- Attempt fee posting
UPDATE accounts
SET Balance = Balance - 50
WHERE AccountID = 101;

-- Undo only the fee operation
ROLLBACK TO SAVEPOINT transfer_completed;

-- Verify balances before commit
SELECT * FROM accounts;

-- Retain transfer and commit
COMMIT;

-- Final verification
SELECT * FROM accounts;
SELECT * FROM account_transactions;


-- =====================================================
-- FINAL VERIFICATION
-- =====================================================

SELECT
    AccountID,
    AccountHolder,
    Balance,
    AccountStatus
FROM accounts
ORDER BY AccountID;

SELECT
    TransactionID,
    AccountID,
    TransactionType,
    Amount,
    BalanceAfter,
    TransactionDate
FROM account_transactions
ORDER BY TransactionID;
