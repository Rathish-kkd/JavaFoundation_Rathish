# DAY 06 – SET 02 – TASK 04

## Demonstrating INNER JOIN, LEFT JOIN and CROSS JOIN

### Objective
To demonstrate different types of SQL joins using insurance database tables and understand how they combine records from multiple tables.

### Query 1 – INNER JOIN: Policies with Customer Details

**Purpose:** Retrieves policy information along with the corresponding customer details.

**Expected Output:** Displays policy ID, customer name, premium and policy status.

**Why INNER JOIN?**

INNER JOIN returns only records that have matching customer IDs in both tables.

### Query 2 – LEFT JOIN: All Customers and Their Policies

**Purpose:** Displays all customers along with their policy information.

**Expected Output:** Displays customer ID, customer name, policy ID and premium. Customers without policies will have NULL values in the policy columns.

**Why LEFT JOIN?**

LEFT JOIN ensures that every customer is included, even if they do not have an associated policy.

### Query 3 – LEFT JOIN: Policies Without Claims

**Purpose:** Identifies policies that do not have any associated claims.

**Expected Output:** Displays policy ID and premium for policies without claims. Claim columns will be NULL before filtering.

**Why LEFT JOIN?**

LEFT JOIN includes all policies. The IS NULL condition identifies policies without matching claim records.

### Query 4 – INNER JOIN: Product-wise Policy Details

**Purpose:** Calculates the total number of policies and total premium collected for each product.

**Expected Output:** Displays product name, total policies and total premium.

**Why INNER JOIN?**

INNER JOIN retrieves only products that have matching policy records.

### Query 5 – CROSS JOIN: Customer and Product Combinations

**Purpose:** Generates every possible combination of customers and insurance products.

**Expected Output:** Displays customer names and product names in all possible combinations.

**Why CROSS JOIN?**

CROSS JOIN produces a Cartesian product. Every customer is combined with every available product without requiring a matching condition.

### Conclusion
Successfully demonstrated INNER JOIN, LEFT JOIN and CROSS JOIN using insurance database tables. Understood how different joins are useful for retrieving matching records, retaining unmatched records and generating combinations.
