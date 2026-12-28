# Day 9 - Set 3: Telecom Low-Balance Follow-up

## Business Scenario

A telecom operator needs to monitor prepaid subscriber balances and notify customers whose balance falls below 50 units. The system also supports recharge processing, validity tracking and recharge history management.

## Tasks Completed

### Task 1: Views

- Created `vw_prepaid_subscribers` to display only prepaid subscribers.
- Used the view to hide postpaid users.
- Excluded sensitive customer information such as email addresses.
- Created `vw_recharge_summary` to display the total number of recharges and total recharge amount for each prepaid subscriber.

### Task 2: Stored Procedure

- Created `sp_recharge` to process prepaid recharges.
- Added validation for recharge amount, subscriber and recharge plan.
- Used transactions to update the subscriber balance and insert recharge history.
- Used `ROLLBACK` to handle SQL exceptions.
- Returned the updated balance using an OUT parameter.

### Task 3: Stored Function

- Created `fn_validity_days_left` to calculate the remaining validity days.
- Used `DATEDIFF()` to calculate the difference between the validity date and current date.
- Used the function in a SELECT query to display subscriber validity.

### Task 4: Cursor and INSERT SELECT

- Created a `notifications` table to store low-balance notifications.
- Used a cursor with a `NOT FOUND` handler to process subscribers one by one.
- Inserted notification records for prepaid subscribers with balances below 50 units.
- Repeated the same operation using `INSERT ... SELECT`.
- Measured and compared the execution time of both methods using `NOW(6)` and `TIMESTAMPDIFF()`.

### Task 5: Exception Handling

- Used `DECLARE ... HANDLER FOR SQLEXCEPTION` to handle SQL errors.
- Used `SIGNAL SQLSTATE '45000'` to generate a custom error when an invalid recharge amount is provided.
- Verified the error handling using test inputs.

## Files Included

| File | Description |
|---|---|
| `views.sql` | Database creation, tables, sample records and views |
| `procedures.sql` | Recharge procedure, validity function and exception handling |
| `cursor.sql` | Cursor implementation, INSERT SELECT and timing comparison |
| `README.md` | Assignment documentation |

## Verification

- Verified prepaid subscriber details using the views.
- Checked recharge balance updates and recharge history.
- Tested the stored function for validity calculation.
- Verified low-balance notification records.
- Compared cursor and INSERT SELECT execution times.
- Tested custom SQL error handling.

## Concepts Practiced

- SQL Views
- Stored Procedures
- Stored Functions
- Transactions and Rollback
- IN and OUT Parameters
- Cursors and NOT FOUND Handler
- INSERT SELECT
- Execution Time Measurement
- Exception Handling
- SIGNAL SQLSTATE

## Conclusion

Completed the Telecom Low-Balance Follow-up assignment by implementing views, stored procedures, functions, cursors and exception handling in MySQL. Also compared row-by-row processing with a single INSERT SELECT statement to understand their execution-time differences.
