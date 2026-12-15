

USE retail_inventory;

-- Check the supplier before updating the phone number.
SELECT * FROM Supplier WHERE supplier_id = 2;

UPDATE Supplier
SET supplier_phone = '9888888882'
WHERE supplier_id = 2;

-- Select number after update
SELECT * FROM Supplier WHERE supplier_id = 2;


-- Select Product before Delete
SELECT * FROM Product WHERE sku = 'SKU010';

-- Delete the Product
DELETE FROM Product WHERE sku = 'SKU010';

-- Check whether Deletion is successful
SELECT * FROM Product WHERE sku = 'SKU010';

-- Explore MySQL system databases
SHOW DATABASES;
SHOW TABLES FROM information_schema;
SHOW TABLES FROM mysql;
SHOW TABLES FROM performance_schema;
SHOW TABLES FROM sys;

-- Table name, storage engine and approximate row count
SELECT TABLE_NAME, ENGINE, TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'retail_inventory'
AND TABLE_TYPE = 'BASE TABLE';

-- In the above table schema refers to database name

-- InnoDB is a storage engine in MySQL that is responsible for storing, retrieving and managing table data efficiently and reliably.

-- A storage engine is an internal component of MySQL that determines how data is stored, accessed, updated and deleted.