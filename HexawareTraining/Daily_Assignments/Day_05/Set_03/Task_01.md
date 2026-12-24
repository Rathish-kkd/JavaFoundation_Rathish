# Day 5 – Set 3: Hospital Patient Records

## Task 1 – Database Normalisation to 3NF

### 1. Problem Statement

A hospital stores patient visit details in a single wide spreadsheet containing patient name, address, doctor, department, visit date, diagnosis, prescription and bill amount.

Storing all the information in one table can cause data duplication and insertion, update and deletion anomalies.

To avoid these problems, the database is divided into five tables: Patient, Doctor, Department, Visit and Billing.

### 2. Normalisation Process

**First Normal Form (1NF)**

- Each column contains only atomic (single) values.
- Each record is uniquely identified.
- No repeating groups are allowed.

**Second Normal Form (2NF)**

- The table must satisfy 1NF.
- All non-key attributes must depend on the complete primary key.
- Partial dependencies are removed by separating patient, doctor and department details.

**Third Normal Form (3NF)**

- The table must satisfy 2NF.
- No non-key attribute should depend on another non-key attribute.
- Patient, doctor, department, visit and billing information are separated into individual tables.

### 3. Decomposition into Tables

**1. Patient Table**

Stores patient details.

| Column | Description |
|---|---|
| Patient_ID | Primary Key |
| Patient_Name | Name of the patient |
| Address | Patient address |

**2. Department Table**

Stores hospital department details.

| Column | Description |
|---|---|
| Department_ID | Primary Key |
| Department_Name | Name of the department |

**3. Doctor Table**

Stores doctor details and their department.

| Column | Description |
|---|---|
| Doctor_ID | Primary Key |
| Doctor_Name | Name of the doctor |
| Department_ID | Foreign Key |

**4. Visit Table**

Stores patient visit information.

| Column | Description |
|---|---|
| Visit_ID | Primary Key |
| Patient_ID | Foreign Key |
| Doctor_ID | Foreign Key |
| Visit_Date | Date of visit |
| Diagnosis | Patient diagnosis |
| Prescription | Prescribed treatment |

**5. Billing Table**

Stores billing details for each visit.

| Column | Description |
|---|---|
| Bill_ID | Primary Key |
| Visit_ID | Foreign Key |
| Bill_Amount | Total bill amount |
| Status | Billing status |

### 4. Relationships Between Tables

- One patient can have multiple visits.
- One doctor can attend multiple visits.
- One department can have multiple doctors.
- Each visit is associated with one billing record.

### 5. ER Diagram

```mermaid
erDiagram
    PATIENT ||--o{ VISIT : has
    DOCTOR ||--o{ VISIT : attends
    DEPARTMENT ||--o{ DOCTOR : contains
    VISIT ||--|| BILLING : generates

    PATIENT {
        int Patient_ID PK
        varchar Patient_Name
        varchar Address
    }

    DEPARTMENT {
        int Department_ID PK
        varchar Department_Name
    }

    DOCTOR {
        int Doctor_ID PK
        varchar Doctor_Name
        int Department_ID FK
    }

    VISIT {
        int Visit_ID PK
        int Patient_ID FK
        int Doctor_ID FK
        date Visit_Date
        varchar Diagnosis
        varchar Prescription
    }

    BILLING {
        int Bill_ID PK
        int Visit_ID FK
        decimal Bill_Amount
        varchar Status
    }
```

### 6. Advantages of Normalisation

1. Reduces duplicate data.
2. Avoids insertion, update and deletion anomalies.
3. Maintains data consistency.
4. Makes database maintenance easier.
5. Establishes clear relationships between tables.

### Conclusion

The hospital patient records database is divided into five related tables to achieve Third Normal Form (3NF). This structure reduces data duplication and improves data organisation and consistency.
