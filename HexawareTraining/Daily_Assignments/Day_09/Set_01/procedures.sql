
-- =====================================================
-- DAY 09 - SET 01: RETAIL ORDER FULFILMENT
-- FILE: procedures.sql
-- =====================================================

-- TASKS INCLUDED:
-- 1. Create sp_place_order using IN parameters.
-- 2. Use an OUT parameter to return the order number.
-- 3. Validate product stock before placing an order.
-- 4. Insert order and order item records.
-- 5. Update product stock after successful validation.
-- 6. Use a transaction to maintain data consistency.
-- 7. Use DECLARE HANDLER to rollback when an error occurs.
-- 8. Test successful order placement and insufficient stock.

USE RetailOrderFulfilment;


-- =====================================================
-- TASK 1: CREATE STORED PROCEDURE
-- =====================================================

DELIMITER $$

CREATE PROCEDURE sp_place_order(
    IN p_customer_id INT,
    IN p_product_id INT,
    IN p_quantity INT,
    OUT p_order_id INT
)
BEGIN

    DECLARE v_stock INT;

    -- Rollback transaction if any SQL exception occurs.
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Validate customer
    IF NOT EXISTS (
        SELECT 1
        FROM customers
        WHERE customer_id = p_customer_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Customer does not exist';
    END IF;

    -- Validate quantity
    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    -- Get product stock and lock the row.
    SELECT stock_quantity
    INTO v_stock
    FROM products
    WHERE product_id = p_product_id
    FOR UPDATE;

    -- Validate product existence and stock.
    IF v_stock IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Product does not exist';
    END IF;

    IF v_stock < p_quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock available';
    END IF;

    -- Insert order
    INSERT INTO orders (
        customer_id,
        order_date,
        order_status
    )
    VALUES (
        p_customer_id,
        CURDATE(),
        'Pending'
    );

    -- Get generated order ID
    SET p_order_id = LAST_INSERT_ID();

    -- Insert order item
    INSERT INTO order_items (
        order_id,
        product_id,
        quantity,
        unit_price
    )
    SELECT
        p_order_id,
        product_id,
        p_quantity,
        selling_price
    FROM products
    WHERE product_id = p_product_id;

    -- Update product stock
    UPDATE products
    SET stock_quantity = stock_quantity - p_quantity
    WHERE product_id = p_product_id;

    -- Commit transaction
    COMMIT;

END $$

DELIMITER ;


-- =====================================================
-- TASK 2: TEST SUCCESSFUL ORDER PLACEMENT
-- =====================================================

SET @new_order_id = 0;

CALL sp_place_order(1, 101, 2, @new_order_id);

-- Display generated order number
SELECT @new_order_id AS Generated_Order_ID;


-- Verify inserted order
SELECT *
FROM orders
WHERE order_id = @new_order_id;


-- Verify inserted order item
SELECT *
FROM order_items
WHERE order_id = @new_order_id;


-- Verify updated product stock
SELECT product_id, product_name, stock_quantity
FROM products
WHERE product_id = 101;


-- =====================================================
-- TASK 3: TEST INSUFFICIENT STOCK
-- =====================================================

-- Mouse has only 6 units after views.sql testing.
-- Requesting 10 units should generate an error.
-- The transaction will be rolled back.

SET @failed_order_id = NULL;

-- Execute separately to observe the error.

-- CALL sp_place_order(2, 102, 10, @failed_order_id);


-- =====================================================
-- TASK 4: VERIFY ROLLBACK
-- =====================================================

-- After the insufficient-stock error, verify that
-- no order or order item was inserted and stock
-- remains unchanged.

SELECT *
FROM orders
ORDER BY order_id DESC;

SELECT *
FROM order_items
ORDER BY order_item_id DESC;

SELECT product_id, product_name, stock_quantity
FROM products
WHERE product_id = 102;


-- =====================================================
-- END OF procedures.sql
-- =====================================================
