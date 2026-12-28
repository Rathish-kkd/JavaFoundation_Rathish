
-- =====================================================
-- DAY 09 - SET 01: RETAIL ORDER FULFILMENT
-- FILE: views.sql
-- =====================================================

-- TASKS INCLUDED:
-- 1. Create vw_order_summary view hiding cost price
--    and supplier information.
-- 2. Create vw_low_stock view to identify products
--    with low stock quantities.
-- 3. Demonstrate an updatable view using WITH CHECK OPTION.
-- 4. Verify views using SELECT statements.
-- 5. Test valid and invalid updates through the view.

-- =====================================================
-- 1. CREATE DATABASE
-- =====================================================

CREATE DATABASE IF NOT EXISTS RetailOrderFulfilment;

USE RetailOrderFulfilment;


-- =====================================================
-- 2. CREATE TABLES
-- =====================================================

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(15)
);


CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    cost_price DECIMAL(10,2),
    selling_price DECIMAL(10,2),
    supplier VARCHAR(100),
    stock_quantity INT NOT NULL
);


CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30) DEFAULT 'Pending',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


CREATE TABLE IF NOT EXISTS order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- =====================================================
-- 3. INSERT SAMPLE DATA
-- =====================================================

INSERT INTO customers
(customer_id, customer_name, email, phone)
VALUES
(1, 'Arun Kumar', 'arun@gmail.com', '9876543210'),
(2, 'Priya', 'priya@gmail.com', '9876543211'),
(3, 'Rahul', 'rahul@gmail.com', '9876543212');


INSERT INTO products
(product_id, product_name, cost_price, selling_price,
 supplier, stock_quantity)
VALUES
(101, 'Keyboard', 500, 750, 'ABC Suppliers', 50),
(102, 'Mouse', 200, 350, 'XYZ Suppliers', 5),
(103, 'Monitor', 5000, 6500, 'Tech Suppliers', 8),
(104, 'Laptop Stand', 700, 1000, 'ABC Suppliers', 30),
(105, 'USB Cable', 100, 180, 'XYZ Suppliers', 3);


INSERT INTO orders
(order_id, customer_id, order_date, order_status)
VALUES
(201, 1, '2026-12-20', 'Completed'),
(202, 2, '2026-12-25', 'Pending'),
(203, 3, '2026-12-26', 'Processing');


INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(201, 101, 2, 750),
(201, 102, 1, 350),
(202, 103, 1, 6500),
(202, 105, 2, 180),
(203, 104, 3, 1000);


-- =====================================================
-- TASK 1: CREATE ORDER SUMMARY VIEW
-- =====================================================

-- This view displays order details and customer
-- information without exposing cost price or supplier.

CREATE OR REPLACE VIEW vw_order_summary AS
SELECT
    o.order_id,
    c.customer_name,
    o.order_date,
    o.order_status,
    SUM(oi.quantity) AS total_quantity,
    SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    c.customer_name,
    o.order_date,
    o.order_status;


-- VERIFY ORDER SUMMARY VIEW

SELECT * FROM vw_order_summary;


-- =====================================================
-- TASK 2: CREATE LOW STOCK VIEW
-- =====================================================

-- This view displays products having stock quantity
-- less than or equal to 10.

CREATE OR REPLACE VIEW vw_low_stock AS
SELECT
    product_id,
    product_name,
    stock_quantity
FROM products
WHERE stock_quantity <= 10;


-- VERIFY LOW STOCK VIEW

SELECT * FROM vw_low_stock;


-- =====================================================
-- TASK 3: UPDATABLE VIEW WITH CHECK OPTION
-- =====================================================

-- This view allows updates only when the stock
-- quantity remains less than or equal to 10.

CREATE OR REPLACE VIEW vw_low_stock_update AS
SELECT
    product_id,
    product_name,
    stock_quantity
FROM products
WHERE stock_quantity <= 10
WITH CHECK OPTION;


-- VERIFY UPDATABLE VIEW

SELECT * FROM vw_low_stock_update;


-- =====================================================
-- TASK 4: TEST VALID UPDATE
-- =====================================================

-- Updating stock quantity to 6 is valid because
-- it satisfies the view condition.

UPDATE vw_low_stock_update
SET stock_quantity = 6
WHERE product_id = 102;


-- VERIFY VALID UPDATE

SELECT * FROM vw_low_stock_update
WHERE product_id = 102;



-- =====================================================
-- FINAL VERIFICATION
-- =====================================================

SELECT * FROM customers;

SELECT * FROM products;

SELECT * FROM orders;

SELECT * FROM order_items;

SELECT * FROM vw_order_summary;

SELECT * FROM vw_low_stock;

SELECT * FROM vw_low_stock_update;


-- =====================================================
-- END OF views.sql
-- =====================================================
