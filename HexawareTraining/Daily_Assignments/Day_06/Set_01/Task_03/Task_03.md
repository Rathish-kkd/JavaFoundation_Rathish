
# Day 06 - Set 01 - Task 03

## Demonstrating NULL Behaviour in Aggregate Functions

**Database:** ClassicModels  
**Tool:** MySQL Workbench 8.4 LTS

### Objective
To demonstrate how NULL values behave when aggregate functions are used in SQL.

### Functions Used

1. COUNT(*) - Counts all records, including records containing NULL values.
2. COUNT(column) - Counts only non-NULL values in the specified column.
3. SUM() - Calculates the total by ignoring NULL values.
4. AVG() - Calculates the average by ignoring NULL values.

### Expected Result
The output displays:
- Total number of records.
- Number of non-NULL shipped dates.
- Number of NULL shipped dates.
- Total credit limit.
- Average credit limit.

### Conclusion
Successfully demonstrated the behaviour of NULL values in SQL aggregate functions.
