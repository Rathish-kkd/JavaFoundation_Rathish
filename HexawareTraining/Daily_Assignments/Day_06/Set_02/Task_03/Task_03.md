# DAY 06 – SET 02 – TASK 03

## Products with Claim Ratio Above 60 Percent

### Objective
To identify insurance products whose claim ratio exceeds 60% using aggregate functions, GROUP BY and HAVING clauses.

### SQL Concepts Used
- INNER JOIN
- LEFT JOIN
- GROUP BY
- HAVING
- SUM()
- ROUND()
- COALESCE()
- NULLIF()

### Query Purpose
The query calculates the total premium collected and total claim amount for each insurance product.

It then calculates the claim ratio using the formula:

**Claim Ratio = (Total Claims / Total Premium) × 100**

The HAVING clause filters only those products whose claim ratio is greater than 60%.

### Expected Output

| Product ID | Product Name | Total Premium | Total Claims | Claim Ratio |
|---|---|---:|---:|---:|
| Product ID | Product name | Total premium | Total claims | Above 60% |

*The actual output depends on the records available in the database.*

### Explanation
1. INNER JOIN connects products and policies.
2. LEFT JOIN includes policies even when no claims are recorded.
3. SUM() calculates total premium and claim amounts.
4. GROUP BY combines records based on each product.
5. HAVING filters products with a claim ratio above 60%.
6. ROUND() formats the calculated ratio to two decimal places.
7. COALESCE() replaces missing claim totals with zero.
8. NULLIF() prevents division by zero.

### Conclusion
Successfully used GROUP BY and HAVING with aggregate functions to identify insurance products with a claim ratio above 60%.
