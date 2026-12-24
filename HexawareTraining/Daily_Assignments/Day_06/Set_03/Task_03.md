# DAY 06 – SET 03 – TASK 03

## Demonstrating NULL Effects on SUM() and AVG()

### Objective
To understand how NULL values affect aggregate functions such as SUM() and AVG() and handle missing usage records using IFNULL() and COALESCE().

### Query 1 – Display Subscribers with Their Usage Records

**Purpose:** Retrieves all subscribers and their corresponding usage records.

**SQL Concepts:** LEFT JOIN.

**Expected Output:** Displays subscriber ID, subscriber name and data usage. Subscribers without usage records display NULL values.

### Query 2 – Demonstrate SUM() and AVG() with NULL Values

**Purpose:** Calculates total and average data usage while demonstrating how aggregate functions handle NULL values.

**SQL Concepts:** LEFT JOIN, SUM(), AVG().

**Expected Output:** Displays total data usage and average data usage. NULL values are ignored by both aggregate functions.

### Query 3 – Handle NULL Values Using IFNULL()

**Purpose:** Replaces missing data usage values with zero and calculates total data usage for each subscriber.

**SQL Concepts:** IFNULL(), SUM(), GROUP BY.

**Expected Output:** Displays subscriber ID, subscriber name and total data usage. Subscribers without usage records display zero.

### Query 4 – Handle NULL Values Using COALESCE()

**Purpose:** Uses COALESCE() to replace missing call-minute values with zero.

**SQL Concepts:** COALESCE(), SUM(), GROUP BY.

**Expected Output:** Displays subscriber ID, subscriber name and total call minutes.

### Query 5 – Compare SUM() and AVG() Before and After Handling NULL

**Purpose:** Compares aggregate results before and after replacing NULL values with zero.

**SQL Concepts:** SUM(), AVG(), IFNULL().

**Expected Output:**
- Sum without replacement
- Average without replacement
- Sum with IFNULL()
- Average with IFNULL()

### Key Observations

- SUM() ignores NULL values.
- AVG() ignores NULL values.
- IFNULL() replaces NULL with a specified value.
- COALESCE() returns the first non-NULL value.
- Replacing NULL with zero can change the average calculation.

### Conclusion
Successfully demonstrated the effect of NULL values on aggregate functions and handled missing telecom usage records using IFNULL() and COALESCE().
