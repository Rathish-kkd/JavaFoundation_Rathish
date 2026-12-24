# Day 5 – Set 1 – Task 1: Normalisation to 3NF

## Retail Inventory Management

### Original Spreadsheet

The retailer maintains all product and stock details in a single spreadsheet with the following columns:

- SKU
- Product Name
- Category
- Supplier Name
- Supplier Phone
- Warehouse
- Quantity
- Reorder Level

### 1. Normalisation to 3NF

To reduce data duplication and improve data consistency, the original spreadsheet is divided into five tables.

**1. Category Table**

| CategoryID (PK) | CategoryName |
|---|---|
| 1 | Electronics |
| 2 | Furniture |

**2. Supplier Table**

| SupplierID (PK) | SupplierName | SupplierPhone |
|---|---|---|
| 1 | ABC Suppliers | 9876543210 |
| 2 | XYZ Traders | 9876501234 |

**3. Warehouse Table**

| WarehouseID (PK) | WarehouseName |
|---|---|
| 1 | Main Warehouse |
| 2 | North Warehouse |

**4. Product Table**

| SKU (PK) | ProductName | CategoryID (FK) | SupplierID (FK) |
|---|---|---|---|
| P101 | Keyboard | 1 | 1 |
| P102 | Chair | 2 | 2 |

**5. Inventory Table**

| SKU (PK, FK) | WarehouseID (PK, FK) | Quantity | ReorderLevel |
|---|---|---|---|
| P101 | 1 | 50 | 10 |
| P102 | 2 | 30 | 5 |

### 2. Anomalies in the Original Table

**Insert Anomaly:**
- A new supplier cannot be added unless a product is also added.
- A new warehouse cannot be recorded without adding product stock information.

**Update Anomaly:**
- If a supplier changes their phone number, multiple rows need to be updated.
- This may lead to inconsistent supplier information.

**Delete Anomaly:**
- If the last product supplied by a supplier is deleted, the supplier details may also be lost.
- Deleting the last product in a warehouse may remove the only record of that warehouse.

### 3. ER Diagram

**Tables and Relationships:**

- One Category can have many Products.
- One Supplier can supply many Products.
- One Product can be stored in many Warehouses.
- One Warehouse can store many Products.
- Inventory connects Product and Warehouse.

### 4. Explanation of 3NF

**First Normal Form (1NF):**
- Each column contains atomic values.
- There are no repeating groups.
- Each record can be uniquely identified.

**Second Normal Form (2NF):**
- The tables satisfy 1NF.
- All non-key attributes depend on the complete primary key.
- In the Inventory table, Quantity and ReorderLevel depend on both SKU and WarehouseID.

**Third Normal Form (3NF):**
- The tables satisfy 2NF.
- There are no transitive dependencies.
- Supplier details, category details and warehouse details are stored separately.

### Result

The original spreadsheet is divided into five related tables: Category, Supplier, Warehouse, Product and Inventory. This reduces duplicate data, avoids anomalies and improves data consistency.
