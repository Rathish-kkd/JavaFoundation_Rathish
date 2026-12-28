
# Day 9 – Set 2: Insurance Premium Processing

## Business Scenario

An insurance company manages customer policies, premium payments, renewals, and claims. The system helps identify policies due for renewal, process policy renewals, calculate discounts, and update lapsed policies.

## Database Name

`InsurancePremiumProcessing`

## Tables Created

1. **customers** – Stores customer details such as name, email, phone number, and address.
2. **policies** – Stores policy information, premium amount, coverage amount, renewal date, and payment status.
3. **claims** – Stores claim details associated with insurance policies.
4. **policy_audit** – Maintains a record of policy renewals and status changes.

## Files Included

| File Name | Description |
|---|---|
| `views.sql` | Creates the policy renewal view and demonstrates the CHECK OPTION. |
| `procedures.sql` | Creates the policy renewal procedure with validation, transaction handling, and audit logging. |
| `cursor.sql` | Creates the premium discount function, cursor-based lapsed policy processing, and set-based alternative. |

## Tasks Completed

### Task 1 – Create Policy Due View

- Created `vw_policy_due` to display policies due for renewal within the next 30 days.
- Joined customer and policy details.
- Excluded sensitive customer information from the view.

### Task 2 – Policy Renewal Procedure

- Created `sp_renew_policy`.
- Validated whether the policy exists and is active.
- Checked for pending claims before renewal.
- Recalculated the premium with a 5% renewal adjustment.
- Updated the renewal date by one year.
- Inserted renewal details into the `policy_audit` table.
- Used transaction handling with COMMIT and ROLLBACK.

### Task 3 – Premium Discount Function

- Created `fn_premium_with_no_claim_discount`.
- Applied a 10% discount for policies without any claim records.
- Used the function in a SELECT query to generate a premium report.

### Task 4 – Cursor and Set-Based Processing

- Created a cursor to identify policies with overdue renewal dates and pending payments.
- Updated the policy status to `LAPSED`.
- Inserted each status change into the audit table.
- Implemented an alternative set-based approach using UPDATE and INSERT SELECT.

### Task 5 – INOUT Parameter

- Used an INOUT parameter to maintain the running count of processed policies.
- Displayed the updated count after processing.

## Cursor vs Set-Based Approach

| Cursor Approach | Set-Based Approach |
|---|---|
| Processes policies one by one. | Processes multiple policies together. |
| Uses FETCH and LOOP. | Uses UPDATE and INSERT SELECT. |
| Requires more execution steps. | Generally requires fewer execution steps. |
| Useful when individual row processing is required. | Preferred for bulk data processing. |

## Verification

The following operations can be verified in MySQL Workbench:

- Display policies using `vw_policy_due`.
- Execute the renewal procedure for a valid policy.
- Test renewal validation for pending claims and invalid policy IDs.
- Generate the premium report using the discount function.
- Execute cursor-based lapsed policy processing.
- Execute set-based lapsed policy processing.
- Check updated policy statuses and audit records.
- Verify the processed policy count returned through the INOUT parameter.

**Note:** The cursor and set-based approaches should be tested independently. If the cursor has already updated a policy to `LAPSED`, reset its status to `ACTIVE` before testing the set-based approach.

## Conclusion

Completed the Insurance Premium Processing database assignment using MySQL. Practised views, stored procedures, user-defined functions, transactions, exception handling, cursors, set-based operations, and INOUT parameters.
