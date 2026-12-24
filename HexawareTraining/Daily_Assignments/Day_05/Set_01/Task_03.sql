
USE RetailInventoryDB;

-- Task 3: Insert 10 records into each table

-- 1. Category
INSERT INTO Category (CategoryName) VALUES
('Electronics'),
('Furniture'),
('Stationery'),
('Clothing'),
('Groceries'),
('Appliances'),
('Sports'),
('Toys'),
('Footwear'),
('Accessories');

-- 2. Supplier
INSERT INTO Supplier (SupplierName, SupplierPhone) VALUES
('ABC Suppliers', '9876543210'),
('XYZ Traders', '9876501234'),
('Global Supply', '9876512345'),
('Prime Distributors', '9876523456'),
('Metro Suppliers', '9876534567'),
('Smart Traders', '9876545678'),
('City Wholesale', '9876556789'),
('National Supply', '9876567890'),
('Bright Suppliers', '9876578901'),
('Universal Traders', '9876589012');

-- 3. Warehouse
INSERT INTO Warehouse (WarehouseName) VALUES
('Main Warehouse'),
('North Warehouse'),
('South Warehouse'),
('East Warehouse'),
('West Warehouse'),
('Central Warehouse'),
('City Warehouse'),
('Industrial Warehouse'),
('Retail Warehouse'),
('Storage Warehouse');

-- 4. Product
INSERT INTO Product (SKU, ProductName, CategoryID, SupplierID) VALUES
('P101', 'Keyboard', 1, 1),
('P102', 'Office Chair', 2, 2),
('P103', 'Notebook', 3, 3),
('P104', 'T-Shirt', 4, 4),
('P105', 'Rice Bag', 5, 5),
('P106', 'Mixer Grinder', 6, 6),
('P107', 'Football', 7, 7),
('P108', 'Toy Car', 8, 8),
('P109', 'Running Shoes', 9, 9),
('P110', 'Watch', 10, 10);

-- 5. Inventory
INSERT INTO Inventory (SKU, WarehouseID, Quantity, ReorderLevel) VALUES
('P101', 1, 50, 10),
('P102', 2, 30, 5),
('P103', 3, 100, 20),
('P104', 4, 75, 15),
('P105', 5, 200, 40),
('P106', 6, 25, 5),
('P107', 7, 60, 10),
('P108', 8, 80, 15),
('P109', 9, 45, 10),
('P110', 10, 35, 5);

-- Verify records
SELECT * FROM Category;
SELECT * FROM Supplier;
SELECT * FROM Warehouse;
SELECT * FROM Product;
SELECT * FROM Inventory;

-- Four deliberately failing inserts
-- Execute these separately to observe the errors.

-- 1. Duplicate primary key
INSERT INTO Product VALUES ('P101', 'Mouse', 1, 1);

-- 2. Missing parent record
INSERT INTO Product VALUES ('P111', 'Monitor', 1, 99);

-- 3. Negative quantity
INSERT INTO Inventory VALUES ('P101', 1, -10, 5);

-- 4. NULL in mandatory column
INSERT INTO Supplier (SupplierName, SupplierPhone)
VALUES (NULL, '9876590123');
