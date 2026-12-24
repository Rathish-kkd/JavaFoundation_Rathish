
# Day 06 - Set 02 - Task 01

## Insurance Policy Reporting – Eight SQL Queries

**Database:** insurance_db  
**Tool:** MySQL Workbench 8.4 LTS

### Objective
To write eight SQL queries for an insurance company's policy-administration team. These queries generate reports about policies, premiums, customers, claims, age groups and agent performance.

### Database Structure

| Table | Purpose |
|---|---|
| customers | Stores customer details and date of birth. |
| products | Stores insurance product information. |
| agents | Stores insurance agent details. |
| policies | Stores policy details, premiums and expiry dates. |
| claims | Stores customer claim details and claim amounts. |

### Query 1 - Policies Expiring in the Next 30 Days

**Explanation:**
- CURDATE() gets the current date.
- DATE_ADD() calculates the date after 30 days.
- BETWEEN selects policies within the given date range.
- The status condition selects only active policies.

**Expected Result (assuming current date is 24-Dec-2026):**

| Policy ID | Customer ID | Expiry Date | Premium |
|---|---|---|---:|
| 1005 | 3 | 2026-12-28 | 16000.00 |
| 1003 | 2 | 2027-01-02 | 15000.00 |
| 1001 | 1 | 2027-01-05 | 12000.00 |

### Query 2 - Premium per Product

**Explanation:**
- JOIN combines product and policy information.
- SUM() calculates the total premium for each product.
- GROUP BY groups policies based on products.
- ORDER BY sorts products from highest to lowest premium.

**Expected Result:**

| Product | Total Premium |
|---|---:|
| Motor Insurance | 71000.00 |
| Life Insurance | 70000.00 |
| Health Insurance | 54000.00 |

### Query 3 - Customers with More Than One Active Policy

**Explanation:**
- WHERE selects only active policies.
- COUNT() counts the policies for each customer.
- GROUP BY groups records by customer.
- HAVING displays customers with more than one active policy.

**Expected Result:**

| Customer ID | Customer Name | Total Policies |
|---|---|---:|
| 1 | Arun Kumar | 2 |
| 2 | Bala Raj | 2 |
| 4 | Divya Sri | 2 |
| 5 | Meena Devi | 2 |

### Query 4 - Claim Ratio per Product

**Explanation:**
- JOIN connects products with policies.
- LEFT JOIN includes policies even when no claim exists.
- SUM() calculates total premiums and claims.
- COALESCE() replaces NULL claim amounts with zero.
- Claim ratio is calculated as total claims divided by total premiums multiplied by 100.

**Expected Result:**

| Product | Total Premium | Total Claims | Claim Ratio |
|---|---:|---:|---:|
| Motor Insurance | 71000.00 | 16000.00 | 22.54% |
| Life Insurance | 70000.00 | 10000.00 | 14.29% |
| Health Insurance | 54000.00 | 5000.00 | 9.26% |

### Query 5 - Policies Without Claims

**Explanation:**
- JOIN retrieves customer and product details.
- LEFT JOIN includes policies even when there are no matching claims.
- IS NULL identifies policies without claim records.

**Expected Result:**

| Policy ID | Customer Name | Product | Premium |
|---|---|---|---:|
| 1002 | Arun Kumar | Health Insurance | 18000.00 |
| 1004 | Bala Raj | Life Insurance | 25000.00 |
| 1009 | Priya Sharma | Health Insurance | 20000.00 |
| 1011 | Divya Sri | Life Insurance | 15000.00 |
| 1012 | Meena Devi | Motor Insurance | 20000.00 |

### Query 6 - Average Premium by Age Band

**Explanation:**
- TIMESTAMPDIFF() calculates customer age.
- CASE creates different age groups.
- AVG() calculates the average premium for each age group.
- GROUP BY groups customers based on age band.

**Expected Result (as of 24-Dec-2026):**

| Age Band | Average Premium |
|---|---:|
| Below 30 | 12500.00 |
| 30-49 | 17000.00 |

### Query 7 - Monthly New Policies

**Explanation:**
- DATE_FORMAT() extracts the year and month from the policy start date.
- COUNT() counts the number of new policies.
- GROUP BY groups policies by month.
- ORDER BY arranges the months chronologically.

**Expected Result:**

| Policy Month | Total New Policies |
|---|---:|
| 2026-01 | 2 |
| 2026-02 | 2 |
| 2026-03 | 1 |
| 2026-06 | 1 |
| 2026-07 | 1 |
| 2026-08 | 1 |
| 2026-11 | 1 |
| 2026-12 | 2 |

### Query 8 - Top 5 Agents by Premium

**Explanation:**
- JOIN combines agent and policy details.
- SUM() calculates the total premium handled by each agent.
- GROUP BY groups policies by agent.
- ORDER BY sorts agents based on total premium.
- LIMIT 5 displays the top five agents.

**Expected Result:**

| Agent ID | Agent Name | Total Premium |
|---|---|---:|
| 3 | Priya Anand | 55000.00 |
| 2 | Suresh Raj | 54000.00 |
| 1 | Ravi Kumar | 42000.00 |
| 4 | Kumar Vel | 28000.00 |

### Conclusion

Successfully created eight SQL reporting queries using aggregate functions, joins, grouping, date functions, CASE statements and filtering conditions to generate insurance policy reports.
