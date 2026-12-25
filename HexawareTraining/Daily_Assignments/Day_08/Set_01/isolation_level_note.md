
# Day 8 – Set 1: Bank Funds Transfer

**Database:** MySQL 8.4 LTS

## 1. Overview

This assignment focuses on implementing secure bank fund transfers using MySQL transactions. It demonstrates how transactions maintain data consistency and prevent incomplete financial operations.

## 2. Topics Covered

- Transactions
- ACID Properties
- START TRANSACTION
- COMMIT and ROLLBACK
- SAVEPOINT
- Common Table Expressions (CTEs)
- ROW_NUMBER()
- LAG()
- Autocommit
- READ COMMITTED
- REPEATABLE READ

## 3. Database Design

### Database Name
`BankFundsTransfer`

### Tables Created

**1. accounts**

Stores bank account information.

| Column | Description |
|---|---|
| AccountID | Unique account identifier |
| AccountHolder | Account holder name |
| Balance | Current account balance |
| AccountStatus | Active or inactive status |

**2. account_transactions**

Stores debit and credit transaction history.

| Column | Description |
|---|---|
| TransactionID | Unique transaction identifier |
| AccountID | Account reference |
| TransactionType | Debit or Credit |
| Amount | Transaction amount |
| BalanceAfter | Balance after transaction |
| TransactionDate | Transaction date and time |

Both tables use the InnoDB storage engine to support transactions.

## 4. Sample Data

| AccountID | AccountHolder | Balance | Status |
|---|---|---:|---|
| 101 | Rathish | 10000.00 | ACTIVE |
| 102 | Customer B | 5000.00 | ACTIVE |
| 103 | Customer C | 3000.00 | INACTIVE |

## 5. Task Implementation

### Task 1 – Funds Transfer Using Transactions

Implemented a stored procedure using START TRANSACTION, COMMIT and ROLLBACK.

- Validated sender and receiver account details.
- Checked account status before transferring money.
- Checked sender balance before debit.
- Debited the sender and credited the receiver.
- Recorded both operations in the transaction history.
- Used an exception handler to rollback failed transactions.

**Execution:** Transfer of ₹2,000 from Account 101 to Account 102.

**Result:**

| Account | Initial Balance | Final Balance |
|---|---:|---:|
| 101 | 10000.00 | 8000.00 |
| 102 | 5000.00 | 7000.00 |

**Status:** Successfully executed.

### Task 2 – Deliberate Failure and Rollback

Created a stored procedure to demonstrate transaction failure.

- Started a transaction.
- Debited ₹1,000 from the sender.
- Generated a deliberate SQL error after debit.
- Used an EXIT HANDLER to execute ROLLBACK.
- Verified that the original balances remained unchanged.

**Result:**

The debit operation was reversed successfully. Both account balances remained unchanged.

**Status:** Successfully verified.

### Task 3 – SAVEPOINT and Partial Rollback

Demonstrated the use of SAVEPOINT and ROLLBACK TO SAVEPOINT.

- Transferred ₹1,000 between accounts.
- Created a savepoint after the transfer.
- Attempted to deduct a processing fee of ₹50.
- Rolled back only the fee-posting operation.
- Committed the remaining transfer.

**Result:**

The ₹1,000 transfer was retained, while the ₹50 fee deduction was reversed.

| Account | Balance After Task 3 |
|---|---:|
| 101 | 7000.00 |
| 102 | 8000.00 |

**Status:** Successfully verified.

### Task 4 – CTEs and Window Functions

Created a monthly bank statement using Common Table Expressions.

Implemented:

- **CTE:** Used WITH to organize monthly transaction records.
- **ROW_NUMBER():** Assigned sequential numbers to transactions.
- **LAG():** Retrieved the previous transaction balance.

**Result:**

Generated a monthly statement containing transaction details, previous balance, current balance and transaction number.

**Status:** Successfully executed.

### Task 5 – Autocommit and Isolation Levels

Performed a two-session experiment using MySQL Workbench and InnoDB.

**Autocommit:**
- Demonstrated automatic transaction commitment.
- Disabled autocommit and verified that uncommitted changes were not visible to another session.
- Used COMMIT to make the changes visible.

**READ COMMITTED:**
- Started a transaction in Session A.
- Updated and committed a balance in Session B.
- Verified that Session A could see the newly committed value in its next consistent read.

**REPEATABLE READ:**
- Started a transaction in Session A.
- Read the account balance.
- Updated and committed the balance in Session B.
- Verified that Session A continued seeing its original snapshot.
- After COMMIT, Session A could see the latest balance.

**Status:** Experiment completed.

## 6. Isolation Level Comparison

| Feature | READ COMMITTED | REPEATABLE READ |
|---|---|---|
| Reads committed data | Yes | Yes |
| Non-repeatable reads | Possible | Prevented for consistent reads |
| Snapshot | New snapshot for each consistent read | Same snapshot within transaction |
| MySQL InnoDB default | No | Yes |

## 7. Final Verification

The following checks were performed:

- Account records verified.
- Successful debit and credit operations verified.
- Failed transaction rollback verified.
- SAVEPOINT and partial rollback verified.
- Transaction history verified.
- Monthly statement generated.
- ROW_NUMBER() and LAG() results verified.
- Autocommit behaviour examined.
- READ COMMITTED and REPEATABLE READ compared.

## 8. Deliverables

| File Name | Description |
|---|---|
| transfer.sql | Database setup and Tasks 1, 2 and 3 |
| statement_cte.sql | Task 4 – CTEs and Window Functions |
| isolation_level_note.md | Task 5 – Autocommit and Isolation Levels |

## 9. Conclusion

Successfully implemented bank fund transfers using MySQL transactions. Practised rollback handling, savepoints, CTEs and window functions. Also explored transaction visibility using autocommit and different isolation levels in InnoDB.

The assignment helped understand how MySQL maintains consistency and reliability during financial transactions.
