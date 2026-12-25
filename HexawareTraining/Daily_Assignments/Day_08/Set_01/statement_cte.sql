
-- =====================================================
-- DAY 8 - SET 1: BANK FUNDS TRANSFER
-- FILE: statement_cte.sql
-- TASK 4: CTEs AND WINDOW FUNCTIONS
-- MySQL Version: 8.4 LTS
-- =====================================================

USE BankFundsTransfer;

-- Select account and statement month
SET @account_id = 101;
SET @statement_month = DATE_FORMAT(CURRENT_DATE(), '%Y-%m');

-- =====================================================
-- MONTHLY BANK STATEMENT USING CTE
-- =====================================================

WITH MonthlyStatement AS
(
    SELECT
        TransactionID,
        AccountID,
        TransactionType,
        Amount,
        BalanceAfter,
        TransactionDate
    FROM account_transactions
    WHERE AccountID = @account_id
      AND DATE_FORMAT(TransactionDate, '%Y-%m')
          = @statement_month
),

StatementWithPreviousBalance AS
(
    SELECT
        TransactionID,
        AccountID,
        TransactionType,
        Amount,
        BalanceAfter,
        TransactionDate,

        -- Assign sequential transaction numbers
        ROW_NUMBER() OVER (
            ORDER BY TransactionDate, TransactionID
        ) AS RowNumber,

        -- Retrieve previous transaction balance
        LAG(BalanceAfter) OVER (
            ORDER BY TransactionDate, TransactionID
        ) AS PreviousBalance

    FROM MonthlyStatement
)

-- Display monthly statement
SELECT
    TransactionID,
    AccountID,
    TransactionType,
    Amount,
    PreviousBalance,
    BalanceAfter,
    TransactionDate,
    RowNumber
FROM StatementWithPreviousBalance
ORDER BY TransactionDate, TransactionID;


-- =====================================================
-- ADDITIONAL VERIFICATION
-- =====================================================

-- Verify all transactions for the selected account

SELECT
    TransactionID,
    AccountID,
    TransactionType,
    Amount,
    BalanceAfter,
    TransactionDate
FROM account_transactions
WHERE AccountID = @account_id
ORDER BY TransactionDate, TransactionID;


-- Verify total debit and credit amounts

SELECT
    AccountID,
    SUM(
        CASE
            WHEN TransactionType = 'DEBIT'
            THEN Amount ELSE 0
        END
    ) AS TotalDebit,

    SUM(
        CASE
            WHEN TransactionType = 'CREDIT'
            THEN Amount ELSE 0
        END
    ) AS TotalCredit

FROM account_transactions
GROUP BY AccountID;
