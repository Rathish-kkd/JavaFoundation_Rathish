-- Day 9 - Set 3: Telecom Low-Balance Follow-up
-- Task 4: Cursor and INSERT SELECT Comparison

USE TelecomDB;

-- Create notification table
CREATE TABLE IF NOT EXISTS notifications (
    notification_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT NOT NULL,
    notification_message VARCHAR(255),
    notification_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);


-- Method 1: Using Cursor
-- Insert notification for every prepaid subscriber
-- whose balance is below 50 units.

DELIMITER //

CREATE PROCEDURE sp_low_balance_cursor()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_subscriber_id INT;

    -- Declare cursor
    DECLARE subscriber_cursor CURSOR FOR
        SELECT subscriber_id
        FROM subscribers
        WHERE subscriber_type = 'Prepaid'
          AND balance < 50;

    -- NOT FOUND handler
    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    OPEN subscriber_cursor;

    read_loop: LOOP

        FETCH subscriber_cursor INTO v_subscriber_id;

        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO notifications (
            subscriber_id,
            notification_message
        )
        VALUES (
            v_subscriber_id,
            'Your prepaid balance is below 50 units. Please recharge.'
        );

    END LOOP;

    CLOSE subscriber_cursor;

END //

DELIMITER ;


-- Measure cursor execution time

SET @cursor_start = NOW(6);

CALL sp_low_balance_cursor();

SET @cursor_end = NOW(6);

SET @cursor_time =
    TIMESTAMPDIFF(MICROSECOND, @cursor_start, @cursor_end);

SELECT
    'Cursor Method' AS method,
    @cursor_time AS execution_time_microseconds;


-- Verify cursor notifications

SELECT * FROM notifications;


-- Method 2: Using INSERT ... SELECT
-- Insert notifications in a single SQL statement.

SET @insert_start = NOW(6);

INSERT INTO notifications (
    subscriber_id,
    notification_message
)
SELECT
    subscriber_id,
    'Your prepaid balance is below 50 units. Please recharge.'
FROM subscribers
WHERE subscriber_type = 'Prepaid'
  AND balance < 50;

SET @insert_end = NOW(6);

SET @insert_time =
    TIMESTAMPDIFF(MICROSECOND, @insert_start, @insert_end);

SELECT
    'INSERT SELECT Method' AS method,
    @insert_time AS execution_time_microseconds;


-- Compare execution times

SELECT
    'Cursor Method' AS method,
    @cursor_time AS execution_time_microseconds

UNION ALL

SELECT
    'INSERT SELECT Method',
    @insert_time;


-- Verify all notification records

SELECT
    notification_id,
    subscriber_id,
    notification_message,
    notification_date
FROM notifications
ORDER BY notification_id;
