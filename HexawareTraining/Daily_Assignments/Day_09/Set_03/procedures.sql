-- Day 9 - Set 3: Telecom Low-Balance Follow-up
-- Task 2: Stored Procedure with Validation and Transaction

USE TelecomDB;

DELIMITER //

CREATE PROCEDURE sp_recharge(
    IN p_subscriber_id INT,
    IN p_plan_id INT,
    IN p_amount DECIMAL(10,2),
    OUT p_new_balance DECIMAL(10,2)
)
BEGIN
    DECLARE v_plan_amount DECIMAL(10,2);
    DECLARE v_validity_days INT;
    DECLARE v_subscriber_count INT;
    DECLARE v_new_balance DECIMAL(10,2);

    -- Handle SQL errors and rollback transaction
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    -- Validate recharge amount
    IF p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Recharge amount must be greater than zero';
    END IF;

    -- Validate subscriber
    SELECT COUNT(*)
    INTO v_subscriber_count
    FROM subscribers
    WHERE subscriber_id = p_subscriber_id
      AND subscriber_type = 'Prepaid';

    IF v_subscriber_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid or non-prepaid subscriber';
    END IF;

    -- Validate recharge plan
    SELECT amount, validity_days
    INTO v_plan_amount, v_validity_days
    FROM recharge_plans
    WHERE plan_id = p_plan_id;

    IF p_amount <> v_plan_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Recharge amount does not match the selected plan';
    END IF;

    START TRANSACTION;

    -- Update subscriber balance and plan validity
    UPDATE subscribers
    SET balance = balance + p_amount,
        plan_id = p_plan_id,
        validity_end = DATE_ADD(
            GREATEST(CURDATE(), validity_end),
            INTERVAL v_validity_days DAY
        )
    WHERE subscriber_id = p_subscriber_id;

    -- Insert recharge history
    INSERT INTO recharge_history (
        subscriber_id,
        plan_id,
        recharge_amount
    )
    VALUES (
        p_subscriber_id,
        p_plan_id,
        p_amount
    );

    -- Get updated balance
    SELECT balance
    INTO v_new_balance
    FROM subscribers
    WHERE subscriber_id = p_subscriber_id;

    SET p_new_balance = v_new_balance;

    COMMIT;
END //

DELIMITER ;


-- Task 3: Stored Function to Calculate Validity Days Left

DELIMITER //

CREATE FUNCTION fn_validity_days_left(
    p_validity_end DATE
)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN GREATEST(DATEDIFF(p_validity_end, CURDATE()), 0);
END //

DELIMITER ;


-- Task 5: SQLEXCEPTION Handler and SIGNAL Demonstration

DELIMITER //

CREATE PROCEDURE sp_validate_recharge(
    IN p_amount DECIMAL(10,2)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'Error handled successfully using SQLEXCEPTION handler'
        AS error_message;
    END;

    IF p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Recharge amount must be positive';
    END IF;

    SELECT 'Recharge amount is valid' AS result;
END //

DELIMITER ;


-- Verification for Task 2

SET @new_balance = 0;

CALL sp_recharge(1, 102, 199.00, @new_balance);

SELECT @new_balance AS updated_balance;

SELECT * FROM recharge_history;


-- Verification for Task 3

SELECT
    subscriber_id,
    subscriber_name,
    validity_end,
    fn_validity_days_left(validity_end) AS days_left
FROM vw_prepaid_subscribers;


-- Verification for Task 5

CALL sp_validate_recharge(100);

-- Test error handling
CALL sp_validate_recharge(-50);
