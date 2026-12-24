
# Day 06 - Set 01 - Task 04

## Difference Between WHERE and HAVING

### Objective
To understand the difference between WHERE and HAVING clauses in SQL.

### WHERE Clause
- Filters individual rows before grouping.
- Used with conditions on table columns.

### HAVING Clause
- Filters grouped records after GROUP BY.
- Commonly used with aggregate functions like COUNT(), SUM() and AVG().

### SQL Example

SELECT
    c.customerNumber,
    c.customerName,
    COUNT(o.orderNumber) AS total_orders
FROM customers c
JOIN orders o
    ON c.customerNumber = o.customerNumber
WHERE c.country = 'USA'
GROUP BY c.customerNumber, c.customerName
HAVING COUNT(o.orderNumber) > 3;

### Explanation
- WHERE filters customers belonging to the USA before grouping.
- GROUP BY groups orders based on each customer.
- HAVING displays only customers who placed more than three orders.

### Conclusion
WHERE filters rows before grouping, whereas HAVING filters grouped results after aggregation.
