
-- =====================================================
-- DAY 09 - SET 02: INSURANCE PREMIUM PROCESSING
-- FILE: procedures.sql
-- =====================================================

-- TASKS INCLUDED:
-- 1. Create claims table to track policy claims.
-- 2. Create policy_audit table to record renewals.
-- 3. Create sp_renew_policy using IN parameters.
-- 4. Validate whether the policy is active.
-- 5. Check whether the policy has pending claims.
-- 6. Recalculate the premium during renewal.
-- 7. Update the policy renewal date.
-- 8. Insert an audit record.
-- 9. Use a transaction to maintain consistency.
-- 10. Use an EXIT HANDLER to rollback on errors.
-- 11. Verify successful renewal and error handling.

-- =====================================================
-- 1. SELECT DATABASE
-- =====================================================

USE InsurancePremiumProcessing;


-- =====================================================
-- 2. CREATE CLAIMS TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS claims (
    claim_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT NOT NULL,
    claim_amount DECIMAL(12,2),
    claim_status VARCHAR(20) DEFAULT 'PENDING',
    claim_date DATE,
    FOREIGN KEY (policy_id)
        REFERENCES policies(policy_id)
);


-- =====================================================
-- 3. CREATE POLICY AUDIT TABLE
-- =====================================================

CREATE TABLE IF NOT EXISTS policy_audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT NOT NULL,
    old_premium DECIMAL(10,2),
    new_premium DECIMAL(10,2),
    old_renewal_date DATE,
    new_renewal_date DATE,
    action_type VARCHAR(50),
    action_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    remarks VARCHAR(255),
    FOREIGN KEY (policy_id)
        REFERENCES policies(policy_id)
);


-- =====================================================
-- 4. INSERT SAMPLE CLAIM DATA
-- =====================================================

INSERT INTO claims
(claim_id, policy_id, claim_amount, claim_status, claim_date)
VALUES
(201, 101, 25000, 'APPROVED', CURDATE()),
(202, 102, 15000, 'PENDING', CURDATE()),
(203, 103, 10000, 'REJECTED', CURDATE());


-- =====================================================
-- TASK 2: CREATE STORED PROCEDURE
-- =====================================================

DELIMITER $$

CREATE PROCEDURE sp_renew_policy(
    IN p_policy_id INT
)
BEGIN

    DECLARE v_premium DECIMAL(10,2);
    DECLARE v_new_premium DECIMAL(10,2);

    DECLARE v_old_renewal_date DATE;
    DECLARE v_new_renewal_date DATE;

    DECLARE v_policy_status VARCHAR(20);
    DECLARE v_pending_claims INT DEFAULT 0;

    -- Rollback if any SQL exception occurs.
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Retrieve policy information and lock the row.
    SELECT
        premium_amount,
        renewal_date,
        policy_status
    INTO
        v_premium,
        v_old_renewal_date,
        v_policy_status
    FROM policies
    WHERE policy_id = p_policy_id
    FOR UPDATE;

    -- Validate policy status.
    IF v_policy_status <> 'ACTIVE' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Policy is not active';

    END IF;

    -- Check for pending claims.
    SELECT COUNT(*)
    INTO v_pending_claims
    FROM claims
    WHERE policy_id = p_policy_id
      AND claim_status = 'PENDING';

    IF v_pending_claims > 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Policy has pending claims';

    END IF;

    -- Recalculate premium.
    -- Assumption: Apply a 5% renewal adjustment.

    SET v_new_premium = v_premium * 1.05;

    -- Extend renewal date by one year.
    SET v_new_renewal_date =
        DATE_ADD(v_old_renewal_date, INTERVAL 1 YEAR);

    -- Update policy details.
    UPDATE policies
    SET premium_amount = v_new_premium,
        renewal_date = v_new_renewal_date
    WHERE policy_id = p_policy_id;

    -- Insert renewal audit record.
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
        p_policy_id,
        v_premium,
        v_new_premium,
        v_old_renewal_date,
        v_new_renewal_date,
        'POLICY RENEWAL',
        'Policy renewed successfully'
    );

    COMMIT;

END $$

DELIMITER ;


-- =====================================================
-- TASK 3: TEST SUCCESSFUL POLICY RENEWAL
-- =====================================================

-- Policy 103 is active and has no pending claims.

CALL sp_renew_policy(103);


-- Verify renewed policy.

SELECT *
FROM policies
WHERE policy_id = 103;


-- Verify audit record.

SELECT *
FROM policy_audit
WHERE policy_id = 103;


-- =====================================================
-- TASK 4: TEST PENDING CLAIM VALIDATION
-- =====================================================

-- Policy 102 has a pending claim.
-- The procedure should generate a business error.
-- No renewal or audit record should be inserted.

-- Execute separately to observe the error.

-- CALL sp_renew_policy(102);


-- =====================================================
-- TASK 5: TEST INVALID POLICY
-- =====================================================

-- Policy 999 does not exist.
-- The procedure should generate an SQL error.
-- The transaction handler will rollback.

-- Execute separately to observe the error.

-- CALL sp_renew_policy(999);


-- =====================================================
-- 6. FINAL VERIFICATION
-- =====================================================

-- Display all policies.

SELECT * FROM policies;


-- Display all claims.

SELECT * FROM claims;


-- Display all renewal audit records.

SELECT * FROM policy_audit;


-- =====================================================
-- END OF procedures.sql
-- =====================================================
