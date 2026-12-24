
USE RetailInventoryDB;

-- 1. Display supplier details before update
SELECT * FROM Supplier
WHERE SupplierID = 1;

-- 2. Update supplier phone number
UPDATE Supplier
SET SupplierPhone = '9998877665'
WHERE SupplierID = 1;

-- 3. Display supplier details after update
SELECT * FROM Supplier
WHERE SupplierID = 1;

-- 4. Display discontinued product before deletion
SELECT * FROM Product
WHERE SKU = 'P110';

-- 5. Delete related inventory record
DELETE FROM Inventory
WHERE SKU = 'P110';

-- 6. Delete discontinued product
DELETE FROM Product
WHERE SKU = 'P110';

-- 7. Display product after deletion
SELECT * FROM Product
WHERE SKU = 'P110';
