# Task 1 - Bank Branch Accounts Normalisation

## Objective
To normalise the bank's denormalised spreadsheet into 3NF/BCNF, identify candidate and composite keys, and design an ER diagram.

## 1. Original Spreadsheet

The bank maintains the following details in a single spreadsheet:

- Customer
- Address
- Account Number
- Account Type
- Branch
- Relationship Manager
- Balance

Keeping all these details in one table can cause data duplication and insert, update and delete anomalies.

## 2. Normalisation

The original table is divided into separate tables to reduce duplication and maintain data consistency.

### Customer Table
Stores customer details.

- CustomerID (Primary Key)
- CustomerName
- Address

### Branch Table
Stores bank branch information.

- BranchID (Primary Key)
- BranchName

### RelationshipManager Table
Stores relationship manager details and their branch.

- ManagerID (Primary Key)
- ManagerName
- BranchID (Foreign Key)

### AccountType Table
Stores different types of bank accounts.

- AccountTypeID (Primary Key)
- AccountType

### Account Table
Stores account information and connects the customer, branch, account type and relationship manager.

- AccountID (Primary Key)
- AccountNumber (Unique)
- CustomerID (Foreign Key)
- AccountTypeID (Foreign Key)
- BranchID (Foreign Key)
- ManagerID (Foreign Key)
- Balance
- OpenedDate

## 3. Candidate Keys

A candidate key is an attribute or combination of attributes that uniquely identifies a record.

| Table | Candidate Keys |
|---|---|
| Customer | CustomerID |
| Branch | BranchID |
| RelationshipManager | ManagerID |
| AccountType | AccountTypeID |
| Account | AccountID, AccountNumber |

In the Account table, both AccountID and AccountNumber uniquely identify an account. AccountID is selected as the primary key.

## 4. Composite Keys

A composite key is a key formed using two or more columns together.

In this design, composite primary keys are not required because each table has a single-column primary key. AccountNumber is also unique, so it can identify an account independently.

## 5. Normalisation Steps

### First Normal Form (1NF)
- Each column contains atomic values.
- Repeating groups are removed.
- Each record is uniquely identified.

### Second Normal Form (2NF)
- The table must satisfy 1NF.
- All non-key attributes depend on the complete primary key.
- Separate tables are created for customer, branch, manager and account type details.

### Third Normal Form (3NF)
- The table must satisfy 2NF.
- Non-key attributes should not depend on other non-key attributes.
- Branch, manager and account type details are stored separately to avoid transitive dependencies.

### BCNF
- Every determinant must be a candidate key.
- The selected tables use primary or candidate keys to identify their records.

## 6. Advantages of Normalisation

- Reduces duplicate data.
- Avoids insertion, update and deletion anomalies.
- Improves data consistency.
- Makes database maintenance easier.
- Establishes clear relationships between tables.

## Conclusion

The bank's original spreadsheet is divided into five tables: Customer, Branch, RelationshipManager, AccountType and Account. This structure reduces data duplication and organises account information using primary keys and foreign keys.
