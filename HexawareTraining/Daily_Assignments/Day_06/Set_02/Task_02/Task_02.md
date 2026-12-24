# DAY 06 – SET 02 – TASK 02

## Date, Conditional and String Functions

### Objective
To demonstrate SQL date, conditional and string functions using the insurance database. The queries use DATE_ADD, DATEDIFF, CASE, CONCAT and SUBSTRING to calculate dates, classify customers into age bands and display masked policy numbers.

### Query 1 – Calculate Policy Expiry Date

**Functions Used:** DATE_ADD()

**Purpose:** Calculates an extended expiry date by adding 30 days to the existing policy expiry date.

**Expected Output:** Displays policy ID, original expiry date and expiry date after adding 30 days.

### Query 2 – Calculate Remaining Days

**Functions Used:** DATEDIFF()

**Purpose:** Calculates the number of days remaining until each policy expires.

**Expected Output:** Displays policy ID, expiry date and remaining days. Expired policies show negative values.

### Query 3 – Create Customer Age Bands

**Functions Used:** CASE, TIMESTAMPDIFF()

**Purpose:** Calculates customer age and groups customers into three categories: Below 30, 30–49 and 50 and above.

**Expected Output:** Displays customer ID, customer name, calculated age and corresponding age band.

### Query 4 – Mask Policy Numbers

**Functions Used:** CONCAT(), SUBSTRING()

**Purpose:** Displays a masked policy reference by replacing most of the policy ID with asterisks and showing its last three characters.

**Expected Output:** Displays policy ID and masked policy reference, such as POL-****123.

### Query 5 – Display Policy Expiry Status

**Functions Used:** CASE, DATEDIFF()

**Purpose:** Classifies policies based on their expiry dates.

**Expected Output:**
- Expired – Policy expiry date is in the past.
- Expiring Soon – Policy expires within the next 30 days.
- Active – Policy has more than 30 days remaining.

### Query 6 – Display Customer Policy Details

**Functions Used:** CONCAT(), SUBSTRING()

**Purpose:** Combines customer and product names and displays a masked policy reference.

**Expected Output:** Displays customer and product details, masked policy reference and policy expiry date.

### Conclusion

Successfully demonstrated date, conditional and string functions in MySQL. These functions help calculate policy dates, classify customer age groups, identify expiry status and format policy information for reporting.
