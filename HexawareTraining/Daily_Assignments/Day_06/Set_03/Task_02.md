# DAY 06 – SET 03 – TASK 02

## String and Date Functions

### Objective
To use SQL string and date functions to format invoice numbers and calculate invoice due-date status.

### Query 1 – Format Invoice Numbers

**Functions Used:** CONCAT(), SUBSTRING()

**Purpose:** Generates formatted invoice numbers by adding an INV prefix and leading zeros.

**Expected Output:** Displays invoice IDs with formatted invoice numbers such as INV-00001.

### Query 2 – Calculate Days Remaining Until Due Date

**Function Used:** DATEDIFF()

**Purpose:** Calculates the number of days remaining until each invoice reaches its due date.

**Expected Output:** Displays invoice ID, due date and remaining days. Negative values indicate overdue dates.

### Query 3 – Display Invoice Due-Date Status

**Functions Used:** CASE

**Purpose:** Classifies invoices according to their payment and due-date status.

**Expected Output:**
- Paid – Invoice has been paid.
- Overdue – Due date has passed and payment is pending.
- Due Today – Invoice is due today.
- Pending – Due date is in the future.

### Query 4 – Calculate Overdue Days

**Function Used:** DATEDIFF()

**Purpose:** Calculates the number of days an unpaid invoice has exceeded its due date.

**Expected Output:** Displays invoice ID, due date and overdue days for unpaid overdue invoices.

### Query 5 – Display Formatted Invoice Details

**Functions Used:** CONCAT(), SUBSTRING(), CASE

**Purpose:** Combines invoice formatting, subscriber information, invoice amount and payment status in one report.

**Expected Output:**
- Formatted invoice number
- Subscriber ID
- Invoice amount
- Due date
- Payment status

### SQL Concepts Used
- CONCAT()
- SUBSTRING()
- DATEDIFF()
- CASE
- IS NOT NULL
- WHERE clause

### Conclusion
Successfully used SQL string and date functions to format invoice numbers, calculate overdue days and identify invoice payment statuses.
