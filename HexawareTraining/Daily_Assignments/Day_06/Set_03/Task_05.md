# DAY 06 – SET 03 – TASK 05

## Expected Output Documentation – Telecom Usage and Billing

### Objective
To document the purpose and expected output of eight SQL reporting queries used by a telecom operator to analyse subscriber usage and billing information.

### Query 1 – Total Call Minutes Per Plan

**Purpose:** Calculates the total call minutes consumed by subscribers under each mobile plan.

**Expected Output:**
- Plan name
- Total call minutes

Plans are displayed in descending order of total call minutes.

### Query 2 – Subscribers Exceeding Their Data Limit

**Purpose:** Identifies subscribers whose total data usage exceeds their assigned plan's data limit.

**Expected Output:**
- Subscriber ID
- Subscriber name
- Plan name
- Data limit
- Total data used

Only subscribers who exceed their assigned data limit are displayed.

### Query 3 – Month-wise Revenue

**Purpose:** Calculates the total revenue generated from invoices during each month.

**Expected Output:**
- Invoice month
- Total revenue

Monthly revenue is displayed in chronological order.

### Query 4 – Invoices Overdue by More Than 15 Days

**Purpose:** Identifies unpaid invoices whose due dates have passed by more than 15 days.

**Expected Output:**
- Invoice ID
- Subscriber ID
- Invoice date
- Due date
- Invoice amount
- Overdue days

Only unpaid invoices overdue by more than 15 days are displayed.

### Query 5 – Subscribers with No Usage

**Purpose:** Identifies subscribers who have no call or data usage records.

**Expected Output:**
- Subscriber ID
- Subscriber name
- Phone number

Subscribers without matching usage records are displayed.

### Query 6 – ARPU by Circle

**Purpose:** Calculates Average Revenue Per User (ARPU) for each telecom circle.

**Expected Output:**
- Circle
- ARPU

The report displays average invoice revenue per subscriber in each circle.

**Formula:**

ARPU = Total Invoice Revenue / Total Number of Subscribers

### Query 7 – Plan Popularity

**Purpose:** Identifies the popularity of each mobile plan based on the number of subscribers using it.

**Expected Output:**
- Plan name
- Total subscribers

Plans are arranged in descending order of subscriber count.

### Query 8 – Top 10 Data Consumers

**Purpose:** Identifies the ten subscribers with the highest total data consumption.

**Expected Output:**
- Subscriber ID
- Subscriber name
- Total data used

The top ten subscribers are displayed in descending order of data usage.

### SQL Concepts Used

- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate functions (SUM, AVG, COUNT)
- DATE_FORMAT() and DATEDIFF()
- CONCAT() and SUBSTRING()
- CASE statements
- IFNULL() and COALESCE()
- ORDER BY and LIMIT

### Conclusion

Successfully documented eight SQL reporting queries and their expected outputs. These reports help a telecom operator monitor call usage, data consumption, revenue, overdue invoices, subscriber activity, ARPU and mobile plan popularity.
