
-- Day 8 - Set 3: Retail Inventory Reservation
-- File: reservation.sql

CREATE DATABASE IF NOT EXISTS RetailInventoryReservation;
USE RetailInventoryReservation;

-- Remove old tables if the script is being recreated
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;

-- 1. Create tables

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT,
    stock_quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
) ENGINE = InnoDB;

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(20) DEFAULT 'PENDING',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE = InnoDB;

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE = InnoDB;

-- 2. Insert sample data

INSERT INTO categories VALUES
(1, 'Electronics'),
(2, 'Home Appliances'),
(3, 'Books');

INSERT INTO customers VALUES
(1, 'Arun'),
(2, 'Bala'),
(3, 'Charan');

INSERT INTO products VALUES
(101, 'Laptop', 1, 50, 50000.00),
(102, 'Mouse', 1, 3, 800.00),
(103, 'Keyboard', 1, 25, 1500.00),
(104, 'Monitor', 1, 20, 12000.00),
(201, 'Office Chair', 2, 40, 6000.00),
(202, 'Table Lamp', 2, 8, 1200.00),
(203, 'Study Table', 2, 12, 4500.00),
(301, 'SQL Basics', 3, 100, 500.00),
(302, 'Java Guide', 3, 60, 700.00),
(303, 'Python Guide', 3, 30, 650.00);

-- Sample completed orders for the sales reports

INSERT INTO orders
(order_id, customer_id, order_date, order_status)
VALUES
(9001, 1, '2026-01-10 10:00:00', 'CONFIRMED'),
(9002, 2, '2026-02-12 11:30:00', 'CONFIRMED'),
(9003, 3, '2026-03-15 14:00:00', 'CONFIRMED'),
(9004, 1, '2026-04-18 16:00:00', 'CONFIRMED'),
(9005, 2, '2026-04-22 12:00:00', 'CONFIRMED');

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(9001, 101, 2, 50000.00),
(9001, 103, 3, 1500.00),
(9002, 101, 1, 50000.00),
(9002, 102, 2, 800.00),
(9003, 104, 2, 12000.00),
(9003, 201, 1, 6000.00),
(9004, 101, 1, 50000.00),
(9004, 103, 2, 1500.00),
(9005, 301, 5, 500.00),
(9005, 302, 3, 700.00);

-- 3. Procedure to reserve stock
-- The order is inserted first. If stock is insufficient,
-- the exception handler rolls back the entire transaction.

DROP PROCEDURE IF EXISTS ReserveOrder;

DELIMITER //

CREATE PROCEDURE ReserveOrder(
    IN p_customer_id INT,
    IN p_product_id INT,
    IN p_quantity INT,
    IN p_unit_price DECIMAL(10,2),
    OUT p_order_id INT,
    OUT p_result VARCHAR(150)
)
BEGIN
    DECLARE v_rows INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_order_id = NULL;
        SET p_result = 'Transaction rolled back. Stock may be insufficient or another error occurred.';
    END;

    SET p_order_id = NULL;
    SET p_result = '';

    START TRANSACTION;

    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    -- Create the order
    INSERT INTO orders (customer_id, order_status)
    VALUES (p_customer_id, 'PENDING');

    SET p_order_id = LAST_INSERT_ID();

    -- Decrease stock only when sufficient stock is available
    UPDATE products
    SET stock_quantity = stock_quantity - p_quantity
    WHERE product_id = p_product_id
      AND stock_quantity >= p_quantity;

    SET v_rows = ROW_COUNT();

    IF v_rows = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock or invalid product';
    END IF;

    -- Insert the order line
    INSERT INTO order_items
    (order_id, product_id, quantity, unit_price)
    VALUES
    (p_order_id, p_product_id, p_quantity, p_unit_price);

    COMMIT;

    SET p_result = 'Order reserved successfully';

END //

DELIMITER ;

-- 4. Test a successful reservation

CALL ReserveOrder(
    1, 101, 2, 50000.00,
    @new_order_id, @result
);

SELECT @new_order_id AS OrderID, @result AS Result;

-- 5. Test insufficient stock
-- Product 102 has only 3 units.
-- This request needs 10 units.
-- The order insertion is rolled back.

CALL ReserveOrder(
    2, 102, 10, 800.00,
    @failed_order_id, @failed_result
);

SELECT @failed_order_id AS OrderID, @failed_result AS Result;

-- 6. Release reserved stock when payment fails
-- Only PENDING orders can be cancelled and released.
-- Repeated calls cannot release the same stock twice.

DROP PROCEDURE IF EXISTS ReleaseOrderStock;

DELIMITER //

CREATE PROCEDURE ReleaseOrderStock(
    IN p_order_id INT,
    OUT p_result VARCHAR(150)
)
BEGIN
    DECLARE v_rows INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_result = 'Stock release rolled back';
    END;

    SET p_result = '';

    START TRANSACTION;

    UPDATE orders
    SET order_status = 'CANCELLED'
    WHERE order_id = p_order_id
      AND order_status = 'PENDING';

    SET v_rows = ROW_COUNT();

    IF v_rows = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Order not found or not pending';
    END IF;

    -- Restore all product quantities in the cancelled order
    UPDATE products p
    JOIN (
        SELECT product_id, SUM(quantity) AS total_quantity
        FROM order_items
        WHERE order_id = p_order_id
        GROUP BY product_id
    ) oi ON p.product_id = oi.product_id
    SET p.stock_quantity =
        p.stock_quantity + oi.total_quantity;

    COMMIT;

    SET p_result = 'Payment failed. Reserved stock released successfully';

END //

DELIMITER ;

-- 7. Simulate payment failure for the successful reservation

CALL ReleaseOrderStock(@new_order_id, @release_result);

SELECT @release_result AS ReleaseResult;

-- 8. Verification queries

-- Check current stock
SELECT * FROM products;

-- Check orders and their status
SELECT * FROM orders ORDER BY order_id;

-- Check order lines
SELECT * FROM order_items ORDER BY order_item_id;

-- Check whether the failed reservation created an order
SELECT *
FROM orders
WHERE order_id = @failed_order_id;

-- Check the cancelled order after stock release
SELECT *
FROM orders
WHERE order_id = @new_order_id;
