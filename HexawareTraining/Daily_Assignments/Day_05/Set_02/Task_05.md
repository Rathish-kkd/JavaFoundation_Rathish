
# Set 2 – Task 5: ALTER TABLE

## 1. Add a Column

Added a new column named `kyc_status` to the Customer table.

- Data type: VARCHAR(20)
- Default value: Pending

**Effect:** The Customer table now contains an additional column to store KYC status.

## 2. Rename a Table

Renamed the RelationshipManager table to BankManager.

**Effect:** The table name was changed successfully while retaining its existing records.

## 3. Drop a Constraint

Removed the CHECK constraint on the balance column from the Account table.

**Effect:** The database no longer enforces the non-negative balance condition through this CHECK constraint.

## Conclusion

ALTER TABLE is used to modify an existing table structure by adding columns, renaming tables and removing constraints.
