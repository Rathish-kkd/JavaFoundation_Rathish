# DAY 06 – SET 03 – TASK 01

## Telecom Usage and Billing – Eight SQL Reporting Queries

### Objective
To write eight SQL queries for a telecom operator to generate usage and billing reports using subscribers, plans, call_records and invoices tables.

### Query 1 – Total Call Minutes Per Plan

**Purpose:** Calculates the total call minutes used by subscribers under each mobile plan.

**SQL Concepts:** INNER JOIN, GROUP BY, SUM(), ORDER BY.

**Expected Output:**
- Plan name
- Total call minutes

Plans are displayed in descending order of total call minutes.

### Query 2 – Subscribers Exceeding Their Data Limit

**Purpose:** Identifies subscribers whose total data usage exceeds their assigned plan's data limit.

**SQL Concepts:** INNER JOIN, GROUP BY, HAVING, SUM().

**Expected Output:**
- Subscriber ID
- Subscriber name
- Plan name
- Data limit
- Total data used

Only subscribers who exceed their data limit are displayed.

### Query 3 – Month-wise Revenue

**Purpose:** Calculates the total revenue generated during each month from customer invoices.

**SQL Concepts:** DATE_FORMAT(), GROUP BY, SUM(), ORDER BY.

**Expected Output:**
- Invoice month
- Total revenue

Monthly revenue is displayed in chronological order.

### Query 4 – Invoices Overdue by More Than 15 Days

**Purpose:** Identifies unpaid invoices whose due dates have passed by more than 15 days.

**SQL Concepts:** DATEDIFF(), WHERE, IS NULL.

**Expected Output:**
- Invoice ID
- Subscriber ID
- Invoice date
- Due date
- Amount
- Overdue days

Only unpaid invoices overdue by more than 15 days are displayed.

### Query 5 – Subscribers with No Usage

**Purpose:** Identifies subscribers who have no call or data usage records.

**SQL Concepts:** LEFT JOIN, IS NULL.

**Expected Output:**
- Subscriber ID
- Subscriber name
- Phone number

Subscribers without matching call records are displayed.

### Query 6 – ARPU by Circle

**Purpose:** Calculates Average Revenue Per User (ARPU) for each telecom circle.

**SQL Concepts:** INNER JOIN, GROUP BY, SUM(), COUNT(), ROUND().

**Expected Output:**
- Circle
- ARPU

The report displays the average invoice revenue per subscriber in each circle.

**Formula:**

ARPU = Total Invoice Revenue / Number of Subscribers

### Query 7 – Plan Popularity

**Purpose:** Finds the number of subscribers registered under each mobile plan.

**SQL Concepts:** LEFT JOIN, GROUP BY, COUNT(), ORDER BY.

**Expected Output:**
- Plan name
- Total subscribers

Plans are displayed in descending order of subscriber count.

### Query 8 – Top 10 Data Consumers

**Purpose:** Identifies the ten subscribers with the highest total data consumption.

**SQL Concepts:** INNER JOIN, GROUP BY, SUM(), ORDER BY, LIMIT.

**Expected Output:**
- Subscriber ID
- Subscriber name
- Total data used

The top ten subscribers are displayed in descending order of data usage.

### Conclusion

Successfully created eight SQL reporting queries for telecom usage and billing. These reports help analyse call usage, data consumption, monthly revenue, overdue invoices, subscriber activity, ARPU and plan popularity.
