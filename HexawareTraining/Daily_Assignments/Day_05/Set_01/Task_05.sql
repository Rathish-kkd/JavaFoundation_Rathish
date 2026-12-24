
-- Task 5: Explore MySQL System Databases

-- 1. Display available databases
SHOW DATABASES;

-- 2. Explore information_schema
SHOW TABLES FROM information_schema;

-- 3. Explore mysql database
SHOW TABLES FROM mysql;

-- 4. Explore performance_schema
SHOW TABLES FROM performance_schema;

-- 5. Explore sys database
SHOW TABLES FROM sys;

-- 6. Display tables, storage engine and row count
SELECT
    TABLE_NAME,
    ENGINE,
    TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'RetailInventoryDB';
