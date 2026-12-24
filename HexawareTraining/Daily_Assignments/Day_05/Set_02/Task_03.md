# Set 2 – Task 3: DROP, TRUNCATE and DELETE

## Comparison

| Feature | DELETE | TRUNCATE | DROP |
|---|---|---|---|
| Purpose | Deletes selected records | Deletes all records | Deletes entire table |
| WHERE | Supported | Not supported | Not supported |
| Table Structure | Remains | Remains | Removed |
| AUTO_INCREMENT | Not reset | Reset | Removed with table |
| Rollback | Possible in transaction | Not supported in MySQL | Not supported in MySQL |

## Observation

1. DELETE removed the selected record while keeping the remaining records.
2. TRUNCATE removed all records and reset the AUTO_INCREMENT value.
3. DROP removed the entire table along with its structure.

## Conclusion

DELETE is used to remove specific records.
TRUNCATE is used to remove all records quickly.
DROP is used to remove the complete table.
