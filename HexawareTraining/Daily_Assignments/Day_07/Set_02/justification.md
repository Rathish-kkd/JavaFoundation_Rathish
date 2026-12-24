
# Day 07 - Set 02 - Task 05

**Name:** Rathish M  
**Batch:** 9

## Join and Subquery Justification - Bank Loan Portfolio

### 1. JOIN Selection

| Query | Business Question | Join Type | Reason |
|---|---|---|---|
| 1 | Display loans with customer and branch details | INNER JOIN | Retrieves loans with matching customer and branch information. |
| 2 | Find customers having loans in more than one branch | INNER JOIN | Combines customer and loan records to identify multiple branch relationships. |
| 3 | Find loans without repayment records | LEFT JOIN | Includes all loans and identifies loans without matching repayments using NULL. |
| 4 | Display loans with repayment details | INNER JOIN | Retrieves only loans that have matching repayment records. |
| 5 | Find branches that have no loans | LEFT JOIN | Includes all branches and identifies branches without loans. |
| 6 | Display all branches and their loan details | LEFT JOIN | Displays every branch, even if it has no loans. |
| 7 | Display all customers and their loan details | RIGHT JOIN | Includes every customer, even if they have not taken a loan. |
| 8 | Find guarantors who are also borrowers | SELF JOIN | Compares customer records to identify guarantor and borrower relationships. |
| 9 | Find loans overdue by more than three instalments | LEFT JOIN | Includes loans even when no repayment records exist, allowing unpaid instalments to be counted. |
| 10 | Find customers who share the same city | SELF JOIN | Joins the customers table with itself to compare customers from the same city. |

### 2. Subquery Selection

| Task | Subquery Type | Reason |
|---|---|---|
| Task 2 - Query 1 | Correlated Subquery | Compares each customer's total loan exposure with the average exposure in the same branch. |
| Task 2 - Query 2 | Uncorrelated Subquery | Calculates branch average exposure independently and compares it with customer exposure. |
| Task 3 - Query 1 | EXISTS and NOT EXISTS | Checks whether customers have loans and whether they have no recent repayments. |
| Task 3 - Query 2 | EXISTS | Finds customers who have at least one repayment within the last 60 days. |
| Task 4 | Nested Subquery | Calculates the maximum loan amount for each branch and compares it with the average of all branch maximums. |

## Conclusion

JOIN operations help combine related records from multiple tables. Correlated subqueries perform comparisons using values from the outer query, while uncorrelated subqueries execute independently. EXISTS and NOT EXISTS are useful for checking whether matching records are available. Nested subqueries help solve complex business conditions using multiple levels of queries.
