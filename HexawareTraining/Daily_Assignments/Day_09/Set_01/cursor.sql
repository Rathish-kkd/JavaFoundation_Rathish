
-- =====================================================
-- DAY 09 - SET 01: RETAIL ORDER FULFILMENT
-- FILE: cursor.sql
-- =====================================================



-- =====================================================
-- TASK 1: CREATE ORDER TOTAL FUNCTION WITH TAX
-- =====================================================

DELIMITER $$

CREATE FUNCTION fn_order_total_with_tax(
    p_order_id INT
)
RETURNS DECIMAL(12,2)
DETERMINISTIC
READS SQL DATA
BEGIN

    DECLARE v_order_total DECIMAL(12,2) DEFAULT 0;

    -- Calculate order total
    SELECT COALESCE(SUM(quantity * unit_price), 0)
    INTO v_order_total
    FROM order_items
    WHERE order_id = p_order_id;

    -- Add 18% tax
    RETURN v_order_total + (v_order_total * 0.18);

END $$

DELIMITER ;


-- =====================================================
-- TASK 2: USE FUNCTION INSIDE SELECT
-- =====================================================

SELECT
    order_id,
    fn_order_total_with_tax(order_id) AS total_with_tax
FROM orders;


-- =====================================================
-- TASK 3: FUNCTION AND PROCEDURE COMPARISON
-- =====================================================

-- Stored Function:
-- 1. Must return a value.
-- 2. Can be used inside SELECT statements.
-- 3. Mainly used for calculations and returning results.
-- 4. Uses RETURN to provide the result.

-- Stored Procedure:
-- 1. Does not require a RETURN value.
-- 2. Executed using CALL statement.
-- 3. Can perform multiple database operations.
-- 4. Can use IN, OUT and INOUT parameters.


-- =====================================================
-- TASK 4: CREATE CURSOR-BASED PROCEDURE
-- =====================================================

DELIMITER $$

CREATE PROCEDURE sp_cursor_pending_followups()
BEGIN

    DECLARE v_order_id INT;
    DECLARE v_order_date DATE;
    DECLARE v_done INT DEFAULT 0;

    -- Declare cursor to retrieve old pending orders
    DECLARE order_cursor CURSOR FOR
        SELECT order_id, order_date
        FROM orders
        WHERE order_status = 'Pending'
          AND order_date < CURDATE() - INTERVAL 3 DAY;

    -- Handler to stop cursor when no records remain
    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    OPEN order_cursor;

    read_loop: LOOP

        FETCH order_cursor
        INTO v_order_id, v_order_date;

        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;

        -- Insert follow-up record
        INSERT INTO order_followups (
            order_id,
            followup_date,
            remarks
        )
        VALUES (
            v_order_id,
            CURDATE(),
            'Order pending for more than three days'
        );

    END LOOP;

    CLOSE order_cursor;

END $$

DELIMITER ;


-- =====================================================
-- TASK 5: CREATE FOLLOW-UP TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS order_followups (
    followup_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    followup_date DATE,
    remarks VARCHAR(255),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);


-- =====================================================
-- TASK 6: EXECUTE CURSOR PROCEDURE
-- =====================================================

CALL sp_cursor_pending_followups();


-- VERIFY CURSOR RESULTS

SELECT *
FROM order_followups;


-- =====================================================
-- TASK 7: SET-BASED APPROACH
-- =====================================================

-- Instead of processing each order individually
-- using a cursor, INSERT SELECT processes all
-- matching orders in a single SQL statement.

INSERT INTO order_followups (
    order_id,
    followup_date,
    remarks
)
SELECT
    order_id,
    CURDATE(),
    'Order pending for more than three days'
FROM orders
WHERE order_status = 'Pending'
  AND order_date < CURDATE() - INTERVAL 3 DAY;


-- VERIFY SET-BASED RESULTS

SELECT *
FROM order_followups;


-- =====================================================
-- TASK 8: CURSOR VS SET-BASED COMPARISON
-- =====================================================

-- CURSOR APPROACH:
-- 1. Processes one record at a time.
-- 2. Uses FETCH and LOOP statements.
-- 3. Requires a NOT FOUND handler.
-- 4. Suitable for row-by-row processing.
--
-- SET-BASED APPROACH:
-- 1. Processes multiple records together.
-- 2. Uses a single INSERT SELECT statement.
-- 3. Does not require a cursor or loop.
-- 4. Generally more efficient for bulk operations.


-- =====================================================
-- FINAL VERIFICATION
-- =====================================================

-- Display order totals including tax
SELECT
    order_id,
    fn_order_total_with_tax(order_id) AS total_with_tax
FROM orders;

-- Display pending orders
SELECT *
FROM orders
WHERE order_status = 'Pending'
  AND order_date < CURDATE() - INTERVAL 3 DAY;

-- Display all follow-up records
SELECT *
FROM order_followups;


-- =====================================================
-- END OF cursor.sql
-- =====================================================
