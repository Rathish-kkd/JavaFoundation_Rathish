
-- =====================================================
-- DAY 09 - SET 02: INSURANCE PREMIUM PROCESSING
-- FILE: cursor.sql
-- =====================================================

-- =====================================================
-- 1. SELECT DATABASE
-- =====================================================

USE InsurancePremiumProcessing;


-- =====================================================
-- TASK 1: CREATE PREMIUM DISCOUNT FUNCTION
-- =====================================================

DELIMITER $$

CREATE FUNCTION fn_premium_with_no_claim_discount(
    p_policy_id INT
)
RETURNS DECIMAL(12,2)
NOT DETERMINISTIC
READS SQL DATA
BEGIN

    DECLARE v_premium DECIMAL(12,2);
    DECLARE v_claim_count INT DEFAULT 0;

    -- Get original premium
    SELECT premium_amount
    INTO v_premium
    FROM policies
    WHERE policy_id = p_policy_id;

    -- Count claims for the policy
    SELECT COUNT(*)
    INTO v_claim_count
    FROM claims
    WHERE policy_id = p_policy_id;

    -- Apply 10% discount if there are no claims
    IF v_claim_count = 0 THEN

        RETURN v_premium * 0.90;

    ELSE

        RETURN v_premium;

    END IF;

END $$

DELIMITER ;


-- =====================================================
-- TASK 2: USE FUNCTION IN A PREMIUM REPORT
-- =====================================================

SELECT
    p.policy_id,
    c.customer_name,
    p.policy_type,
    p.premium_amount AS original_premium,
    fn_premium_with_no_claim_discount(p.policy_id)
        AS premium_after_discount
FROM policies p
JOIN customers c
    ON p.customer_id = c.customer_id;


-- =====================================================
-- TASK 3: CREATE CURSOR-BASED PROCEDURE
-- =====================================================

DELIMITER $$

CREATE PROCEDURE sp_cursor_lapsed_policies(
    INOUT p_processed_count INT
)
BEGIN

    DECLARE v_done INT DEFAULT 0;
    DECLARE v_policy_id INT;
    DECLARE v_premium DECIMAL(10,2);
    DECLARE v_renewal_date DATE;

    -- Declare cursor for policies with lapsed premiums
    DECLARE policy_cursor CURSOR FOR
        SELECT
            policy_id,
            premium_amount,
            renewal_date
        FROM policies
        WHERE renewal_date < CURDATE()
          AND payment_status = 'PENDING'
          AND policy_status <> 'LAPSED';

    -- Handler to detect the end of cursor records
    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    OPEN policy_cursor;

    policy_loop: LOOP

        FETCH policy_cursor
        INTO v_policy_id, v_premium, v_renewal_date;

        IF v_done = 1 THEN
            LEAVE policy_loop;
        END IF;

        -- Update policy status
        UPDATE policies
        SET policy_status = 'LAPSED'
        WHERE policy_id = v_policy_id;

        -- Insert audit record
        INSERT INTO policy_audit (
            policy_id,
            old_premium,
            new_premium,
            old_renewal_date,
            new_renewal_date,
            action_type,
            remarks
        )
        VALUES (
            v_policy_id,
            v_premium,
            v_premium,
            v_renewal_date,
            v_renewal_date,
            'POLICY LAPSED',
            'Policy marked as LAPSED due to pending premium'
        );

        -- Increase running count
        SET p_processed_count = p_processed_count + 1;

    END LOOP;

    CLOSE policy_cursor;

END $$

DELIMITER ;


-- =====================================================
-- TASK 4: TEST CURSOR PROCEDURE
-- =====================================================

-- Initialize running count
SET @processed_count = 0;

-- Execute cursor procedure
CALL sp_cursor_lapsed_policies(@processed_count);

-- Display number of processed policies
SELECT @processed_count AS Cursor_Processed_Count;


-- Verify updated policy status
SELECT
    policy_id,
    policy_status,
    payment_status
FROM policies;


-- Verify audit records
SELECT *
FROM policy_audit
WHERE action_type = 'POLICY LAPSED';


-- =====================================================
-- TASK 5: SET-BASED APPROACH
-- =====================================================

-- This procedure performs the same operation without
-- using a cursor or processing rows individually.

DELIMITER $$

CREATE PROCEDURE sp_setbased_lapsed_policies(
    INOUT p_processed_count INT
)
BEGIN

    DECLARE v_count INT DEFAULT 0;

    -- Start transaction
    START TRANSACTION;

    -- Count matching policies
    SELECT COUNT(*)
    INTO v_count
    FROM policies
    WHERE renewal_date < CURDATE()
      AND payment_status = 'PENDING'
      AND policy_status <> 'LAPSED';

    -- Insert audit records for matching policies
    INSERT INTO policy_audit (
        policy_id,
        old_premium,
        new_premium,
        old_renewal_date,
        new_renewal_date,
        action_type,
        remarks
    )
    SELECT
        policy_id,
        premium_amount,
        premium_amount,
        renewal_date,
        renewal_date,
        'POLICY LAPSED',
        'Policy marked as LAPSED using set-based processing'
    FROM policies
    WHERE renewal_date < CURDATE()
      AND payment_status = 'PENDING'
      AND policy_status <> 'LAPSED';

    -- Update all matching policies together
    UPDATE policies
    SET policy_status = 'LAPSED'
    WHERE renewal_date < CURDATE()
      AND payment_status = 'PENDING'
      AND policy_status <> 'LAPSED';

    -- Add processed records to running count
    SET p_processed_count = p_processed_count + ROW_COUNT();

    COMMIT;

END $$

DELIMITER ;


-- =====================================================
-- TASK 6: TEST SET-BASED PROCEDURE
-- =====================================================

-- IMPORTANT:
-- Test this independently from the cursor approach.
-- Reset eligible policy records before running it
-- if the cursor procedure has already processed them.

-- Example reset for sample policy 105:
-- UPDATE policies
-- SET policy_status = 'ACTIVE'
-- WHERE policy_id = 105
--   AND payment_status = 'PENDING'
--   AND renewal_date < CURDATE();

-- Initialize running count
SET @setbased_count = 0;

-- Execute set-based procedure
CALL sp_setbased_lapsed_policies(@setbased_count);

-- Display number of processed policies
SELECT @setbased_count AS SetBased_Processed_Count;


-- =====================================================
-- TASK 7: FINAL VERIFICATION
-- =====================================================

-- Display all policies
SELECT * FROM policies;

-- Display all audit records
SELECT * FROM policy_audit;

-- Display premium report with no-claim discount
SELECT
    policy_id,
    premium_amount,
    fn_premium_with_no_claim_discount(policy_id)
        AS discounted_premium
FROM policies;


-- =====================================================
-- TASK 8: CURSOR VS SET-BASED COMPARISON
-- =====================================================

-- CURSOR APPROACH:
-- 1. Processes one policy at a time.
-- 2. Uses OPEN, FETCH and CLOSE.
-- 3. Requires a NOT FOUND handler.
-- 4. Uses a loop to update policies.
-- 5. Suitable for row-by-row processing.
--
-- SET-BASED APPROACH:
-- 1. Processes multiple policies together.
-- 2. Uses UPDATE and INSERT SELECT statements.
-- 3. Does not require a cursor.
-- 4. Requires fewer procedural statements.
-- 5. Generally more efficient for bulk processing.


-- =====================================================
-- END OF cursor.sql
-- =====================================================
