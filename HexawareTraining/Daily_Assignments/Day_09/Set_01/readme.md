
# Day 09 - Set 01: Retail Order Fulfilment

## Business Scenario

The retail fulfilment team wants to implement business
rules at the database level so that all applications
follow the same logic while managing customer orders,
product stock and order processing.

This assignment focuses on using MySQL views, stored
procedures, stored functions, cursors, transactions
and exception handling.

## Database Name

`RetailOrderFulfilment`

## Database Tables

The database contains the following tables:

| Table Name | Description |
|---|---|
| customers | Stores customer details. |
| products | Stores product information, prices, suppliers and stock. |
| orders | Stores customer order details and status. |
| order_items | Stores products and quantities for each order. |
| order_followups | Stores follow-up records for pending orders. |

## Files Included

| File Name | Description |
|---|---|
| views.sql | Creates views and demonstrates WITH CHECK OPTION. |
| procedures.sql | Implements order placement using stored procedures and transactions. |
| cursor.sql | Implements stored functions, cursors and set-based processing. |

## Tasks Completed

### Task 1 - Views

Created the following views:

**1. vw_order_summary**
- Displays order and customer details.
- Calculates total quantity and order amount.
- Does not expose cost price and supplier information.

**2. vw_low_stock**
- Displays products with stock quantity less than or equal to 10.
- Helps identify products that need restocking.

**3. Updatable View**
- Created `vw_low_stock_update`.
- Used `WITH CHECK OPTION` to maintain the view condition.
- Valid updates are accepted.
- Updates that violate the condition are rejected.

### Task 2 - Stored Procedure

Created `sp_place_order` to handle order placement.

Features implemented:

- Accepts customer ID, product ID and quantity using IN parameters.
- Returns the generated order ID through an OUT parameter.
- Checks customer and product availability.
- Validates available stock.
- Inserts order and order item records.
- Updates product stock.
- Uses START TRANSACTION and COMMIT.
- Uses an EXIT HANDLER to rollback when an SQL exception occurs.

**Verification:**

- Successful order placement updates stock and inserts order records.
- Insufficient stock generates a business error.
- Failed transactions are rolled back.

### Task 3 - Stored Function

Created `fn_order_total_with_tax`.

Features implemented:

- Accepts an order ID as input.
- Calculates the total order amount.
- Adds 18% tax.
- Returns the final amount.
- Used the function inside a SELECT statement.

### Task 4 - Cursor and Set-Based Processing

Created a cursor-based procedure to identify orders
that have remained pending for more than three days.

**Cursor Approach:**
- Declares a cursor to retrieve pending orders.
- Uses FETCH to process individual records.
- Uses a NOT FOUND handler to detect the end of records.
- Inserts follow-up records for matching orders.

**Set-Based Approach:**
- Uses INSERT INTO ... SELECT.
- Processes all matching orders in one SQL statement.
- Avoids row-by-row processing.

#### Cursor vs Set-Based Comparison

| Cursor Approach | Set-Based Approach |
|---|---|
| Processes one row at a time. | Processes multiple rows together. |
| Uses cursor, FETCH and LOOP. | Uses a single SQL statement. |
| Requires a NOT FOUND handler. | Does not require a cursor handler. |
| More procedural logic. | Less procedural logic. |
| Useful for row-level operations. | Generally better for bulk operations. |

**Conclusion:**

The set-based approach is generally more efficient
and simpler for inserting follow-up records for
multiple pending orders.

### Task 5 - Business Error Handling

Used `SIGNAL SQLSTATE '45000'` to generate custom
business errors.

Examples:

- Customer does not exist.
- Product does not exist.
- Quantity must be greater than zero.
- Insufficient stock available.

The caller receives the custom error message when
a business rule is violated.

## Concepts Used

- MySQL Views
- Updatable Views
- WITH CHECK OPTION
- Stored Procedures
- IN and OUT Parameters
- Stored Functions
- Transactions
- COMMIT and ROLLBACK
- DECLARE HANDLER
- Cursor and FETCH
- NOT FOUND Handler
- Set-Based SQL Operations
- SIGNAL SQLSTATE
- Exception Handling

## Execution Order

Execute the SQL files in the following order:

1. `views.sql`
2. `procedures.sql`
3. `cursor.sql`

The first file creates the database and required
tables and inserts the sample data.

The second file implements and tests order placement.

The third file implements the function, cursor and
set-based processing.

## Verification

The following operations were verified:

- Order summary view displays order information.
- Low-stock view identifies products with low stock.
- WITH CHECK OPTION accepts valid updates and rejects invalid updates.
- Stored procedure creates orders and updates stock.
- Insufficient stock generates an error and rolls back the transaction.
- Stored function calculates order total with tax.
- Cursor identifies old pending orders and inserts follow-up records.
- Set-based statement inserts follow-up records for matching orders.
- SIGNAL generates custom business errors.

## Conclusion

This assignment demonstrates how MySQL database
features can be used to implement business rules
directly at the database level.

Views help simplify data access, stored procedures
manage order operations, functions perform
calculations, and cursors and set-based statements
handle pending orders.

Transactions and exception handling help maintain
data consistency during order processing.
