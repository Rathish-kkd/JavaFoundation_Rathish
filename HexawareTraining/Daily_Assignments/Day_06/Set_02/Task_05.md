# DAY 06 – SET 02 – TASK 05

## Expected Output Documentation – Insurance Policy Reporting

### Objective
To document the purpose and expected output of eight SQL reporting queries used by an insurance policy-administration team.

### Query 1 – Policies Expiring in the Next 30 Days

**Purpose:** Identifies active insurance policies that will expire within the next 30 days.

**Expected Output:**
- Policy ID
- Customer ID
- Expiry date
- Premium

Only active policies with expiry dates between today and the next 30 days are displayed.

### Query 2 – Premium Per Product

**Purpose:** Calculates the total premium collected for each insurance product.

**Expected Output:**
- Product name
- Total premium

Products are displayed in descending order of total premium.

### Query 3 – Customers with More Than One Active Policy

**Purpose:** Identifies customers who have purchased more than one active insurance policy.

**Expected Output:**
- Customer ID
- Customer name
- Total active policies

Only customers having more than one active policy are displayed.

### Query 4 – Claim Ratio Per Product

**Purpose:** Calculates the claim ratio for each insurance product by comparing total claims against total premiums.

**Expected Output:**
- Product name
- Total premium
- Total claims
- Claim ratio percentage

Products are arranged based on their claim ratio in descending order.

**Formula:**

Claim Ratio = (Total Claims / Total Premium) × 100

### Query 5 – Policies Without Claims

**Purpose:** Identifies insurance policies for which no claims have been recorded.

**Expected Output:**
- Policy ID
- Customer name
- Product name
- Premium

Only policies without associated claim records are displayed.

### Query 6 – Average Premium by Age Band

**Purpose:** Calculates the average insurance premium for different customer age groups.

**Expected Output:**
- Age band
- Average premium

Customers are grouped into the following age categories:
- Below 30
- 30–49
- 50 and above

### Query 7 – Monthly New Policies

**Purpose:** Calculates the number of new insurance policies created each month.

**Expected Output:**
- Policy month
- Total new policies

The report displays monthly policy counts in chronological order.

### Query 8 – Top 5 Agents by Premium

**Purpose:** Identifies the five agents who have generated the highest total premium.

**Expected Output:**
- Agent ID
- Agent name
- Total premium

The agents are ranked in descending order of total premium.

### SQL Concepts Used

- SELECT and WHERE clauses
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate functions such as SUM(), COUNT() and AVG()
- DATE_ADD() and DATEDIFF()
- CASE statements
- CONCAT() and SUBSTRING()
- COALESCE() and NULLIF()
- ORDER BY and LIMIT

### Conclusion

Successfully documented eight insurance reporting queries and their expected outputs. These reports help the insurance administration team monitor policy expirations, premium collections, customer activity, claims and agent performance.
