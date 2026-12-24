
# Day 06 - Set 01 - Task 01

## Retail Sales Reporting

**Database:** ClassicModels  
**Tool:** MySQL Workbench 8.4 LTS

### Objective
To generate retail sales reports using SQL joins, aggregate functions and grouping.

### Queries Performed

1. **Top 5 Products by Revenue**
   - Calculates product revenue using SUM().
   - Displays the five highest-revenue products.

2. **Month-wise Sales**
   - Groups orders by month using DATE_FORMAT().
   - Calculates total monthly sales.

3. **Customers with More Than 3 Orders**
   - Uses COUNT() to count customer orders.
   - Uses HAVING to filter customers with more than three orders.

4. **Average Basket Value per City**
   - Calculates the total value of each order.
   - Uses AVG() to find the average order value by city.

5. **Orders Without Payment Records**
   - Uses LEFT JOIN to identify customers without payment records.
   - Note: Payments in ClassicModels are recorded at customer level.

6. **Customers with No Orders**
   - Uses LEFT JOIN and IS NULL to identify customers who have never placed orders.

7. **Product-category Revenue Share**
   - Calculates revenue for each product category.
   - Calculates each category's percentage of total revenue.

8. **Day with the Highest Sales**
   - Groups sales by order date.
   - Displays the date with the highest total sales.

### Concepts Used

- INNER JOIN
- LEFT JOIN
- GROUP BY
- HAVING
- COUNT()
- SUM()
- AVG()
- ROUND()
- DATE_FORMAT()
- Aggregate functions
- Subqueries

### Expected Results

All eight queries were executed successfully in MySQL Workbench.

The results include:
- Top five products by revenue.
- Monthly sales totals.
- Customers with more than three orders.
- Average basket value by city.
- Customers without payment records.
- Customers without orders.
- Product-category revenue and percentage.
- Highest-sales date.

### Conclusion

Successfully generated retail sales reports using SQL aggregate functions, grouping, joins and subqueries.
