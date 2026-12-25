# Day 8 – Set 3: Retail Inventory Reservation

## ACID Properties and Transaction Management

### Business Scenario

An online retailer needs to reserve product stock whenever a customer places an order. The available stock should decrease when the order is placed. If the payment fails, the reserved stock must be returned to the inventory.

Transactions help maintain correct inventory and order information.

## 1. ACID Properties

### A – Atomicity

Atomicity means a transaction should be completed fully or not completed at all.

**Example:**

A customer orders 10 mice, but only 3 are available.

- The system initially inserts an order.
- It tries to decrease the stock by 10.
- The stock update fails because only 3 units are available.
- The transaction is rolled back.
- The order insertion is also cancelled.

Therefore, partial changes are not saved.

### C – Consistency

Consistency means a transaction must keep the database in a valid state.

**Example:**

If a product has 50 units and a customer reserves 5 units, the available stock becomes 45.

The database should not allow stock to become negative. The condition `stock_quantity >= requested_quantity` helps prevent this.

The database should also maintain valid customer, product and order references through foreign keys.

### I – Isolation

Isolation means multiple transactions should not interfere with each other.

**Example:**

Suppose only one laptop is available, and two customers try to reserve it at the same time.

- The first transaction updates the stock.
- The second transaction must wait for the first transaction's lock.
- After the first transaction commits, the second transaction checks the latest stock.
- Since the stock is now zero, the second reservation fails.

This prevents both customers from reserving the same available unit.

### D – Durability

Durability means committed changes remain saved even after a system failure or restart.

**Example:**

A customer successfully reserves a laptop, and the transaction commits.

Even if the application or database server restarts afterward, the committed order and updated stock should remain saved.

In MySQL, using InnoDB supports transaction durability through its recovery mechanisms.

## 2. What Happens with a Non-Transactional Table?

Consider a table created using the MyISAM storage engine instead of InnoDB.

MyISAM does not support transactions or rollback.

For example:

1. The system inserts a new order.
2. It tries to reduce the product stock.
3. The stock update fails because there is insufficient stock.
4. The system tries to roll back the transaction.

With MyISAM, the rollback cannot undo the earlier order insertion. The order may remain in the database even though the stock was not reserved.

This creates inconsistent order information.

**Comparison:**

| Feature | InnoDB | MyISAM |
|---|---|---|
| Transactions | Supported | Not supported |
| COMMIT | Supported | Not supported |
| ROLLBACK | Supported | Not supported |
| Foreign keys | Supported | Not supported |
| ACID transaction support | Supported | Not supported |

## 3. Important SQL Concepts Used

| SQL Concept | Purpose |
|---|---|
| START TRANSACTION | Begins a transaction |
| COMMIT | Saves transaction changes |
| ROLLBACK | Cancels transaction changes |
| UPDATE | Decreases or restores product stock |
| INSERT | Creates orders and order items |
| Correlated Subquery | Compares product stock with its category average |
| CTE | Organizes a query into readable steps |
| ROW_NUMBER() | Ranks products within each category |
| PARTITION BY | Separates ranking or calculations by category or product |
| LAG() | Gets the previous month's sales |
| LEAD() | Gets the next month's sales |

## 4. Verification Performed by the SQL Script

The `reservation.sql` file includes:

- Sample categories, customers and products.
- Sample completed orders and order items.
- A successful stock reservation.
- An insufficient-stock reservation attempt to demonstrate rollback.
- A stock-release procedure for a failed payment.
- Queries to inspect product stock, orders and order items.

The `rank_report.sql` file includes:

- Products below their category's average stock.
- Top three products by sales in each category.
- Month-on-month sales comparison using LAG and LEAD.
- Total revenue by category.

## Conclusion

This assignment demonstrates how transactions protect inventory during order placement. ACID properties help maintain reliable order and stock information, while CTEs and window functions make sales analysis easier to understand.
