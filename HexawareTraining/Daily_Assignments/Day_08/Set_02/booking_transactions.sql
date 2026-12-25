
-- =====================================================
-- DAY 8 - SET 2: AIRLINE SEAT BOOKING
-- FILE: booking_transaction.sql
-- MySQL Version: 8.4 LTS
-- TASKS 1 AND 2
-- =====================================================

-- 1. DATABASE CREATION

CREATE DATABASE IF NOT EXISTS AirlineBooking;
USE AirlineBooking;

-- =====================================================
-- 2. TABLE CREATION
-- =====================================================

CREATE TABLE IF NOT EXISTS flights (
    FlightID INT PRIMARY KEY,
    FlightName VARCHAR(100) NOT NULL,
    Source VARCHAR(100),
    Destination VARCHAR(100),
    FlightDate DATE
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS passengers (
    PassengerID INT PRIMARY KEY,
    PassengerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS seats (
    SeatID INT PRIMARY KEY,
    FlightID INT NOT NULL,
    SeatNumber VARCHAR(10) NOT NULL,
    SeatStatus VARCHAR(20) DEFAULT 'AVAILABLE',
    UNIQUE (FlightID, SeatNumber),
    FOREIGN KEY (FlightID) REFERENCES flights(FlightID)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS bookings (
    BookingID INT AUTO_INCREMENT PRIMARY KEY,
    PassengerID INT NOT NULL,
    FlightID INT NOT NULL,
    SeatID INT NOT NULL,
    Fare DECIMAL(10,2) NOT NULL,
    BookingDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    BookingStatus VARCHAR(20) DEFAULT 'CONFIRMED',

    FOREIGN KEY (PassengerID)
        REFERENCES passengers(PassengerID),

    FOREIGN KEY (FlightID)
        REFERENCES flights(FlightID),

    FOREIGN KEY (SeatID)
        REFERENCES seats(SeatID),

    UNIQUE (SeatID)
) ENGINE = InnoDB;


-- =====================================================
-- 3. INSERT SAMPLE DATA
-- =====================================================

INSERT INTO flights VALUES
(101, 'Air India AI101', 'Chennai', 'Delhi', '2027-01-15'),
(102, 'IndiGo 6E202', 'Coimbatore', 'Mumbai', '2027-01-16');

INSERT INTO passengers VALUES
(1, 'Rathish', 'rathish@example.com'),
(2, 'Arun', 'arun@example.com'),
(3, 'Karthik', 'karthik@example.com'),
(4, 'Priya', 'priya@example.com'),
(5, 'Divya', 'divya@example.com');

INSERT INTO seats VALUES
(1, 101, '1A', 'BOOKED'),
(2, 101, '1B', 'BOOKED'),
(3, 101, '1C', 'BOOKED'),
(4, 101, '1D', 'BOOKED'),
(5, 101, '1E', 'AVAILABLE'),
(6, 102, '2A', 'BOOKED'),
(7, 102, '2B', 'BOOKED'),
(8, 102, '2C', 'AVAILABLE');

-- Sample bookings for report generation
INSERT INTO bookings
(PassengerID, FlightID, SeatID, Fare, BookingStatus)
VALUES
(1, 101, 1, 5000.00, 'CONFIRMED'),
(2, 101, 2, 4500.00, 'CONFIRMED'),
(3, 101, 3, 4500.00, 'CONFIRMED'),
(4, 101, 4, 4000.00, 'CONFIRMED'),
(5, 102, 6, 6000.00, 'CONFIRMED'),
(1, 102, 7, 5500.00, 'CONFIRMED');


-- =====================================================
-- TASK 1: ATOMIC SEAT BOOKING TRANSACTION
-- SELECT ... FOR UPDATE
-- =====================================================

DROP PROCEDURE IF EXISTS BookSeat;

DELIMITER //

CREATE PROCEDURE BookSeat(
    IN p_passenger_id INT,
    IN p_flight_id INT,
    IN p_seat_number VARCHAR(10),
    IN p_fare DECIMAL(10,2)
)
BEGIN
    DECLARE v_seat_id INT DEFAULT NULL;
    DECLARE v_seat_status VARCHAR(20);
    DECLARE v_flight_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Validate passenger
    IF NOT EXISTS (
        SELECT 1
        FROM passengers
        WHERE PassengerID = p_passenger_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Passenger does not exist';
    END IF;

    -- Lock and check selected seat
    SELECT SeatID, SeatStatus, FlightID
    INTO v_seat_id, v_seat_status, v_flight_id
    FROM seats
    WHERE FlightID = p_flight_id
      AND SeatNumber = p_seat_number
    FOR UPDATE;

    -- Validate seat
    IF v_seat_status <> 'AVAILABLE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Seat is already booked';
    END IF;

    IF p_fare <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Fare must be positive';
    END IF;

    -- Insert booking record
    INSERT INTO bookings
    (PassengerID, FlightID, SeatID, Fare, BookingStatus)
    VALUES
    (p_passenger_id, p_flight_id, v_seat_id,
     p_fare, 'CONFIRMED');

    -- Update seat status
    UPDATE seats
    SET SeatStatus = 'BOOKED'
    WHERE SeatID = v_seat_id
      AND SeatStatus = 'AVAILABLE';

    IF ROW_COUNT() <> 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Seat booking failed';
    END IF;

    COMMIT;
END //

DELIMITER ;


-- Execute sample booking
-- Seat 1E is initially available.

CALL BookSeat(2, 101, '1E', 4800.00);

-- Verify booking
SELECT * FROM bookings
ORDER BY BookingID;

-- Verify seat status
SELECT * FROM seats
WHERE FlightID = 101;


-- =====================================================
-- TASK 2: TWO-SESSION LOCKING EXPERIMENT
-- Use Seat 2C (Flight 102) for this experiment.
-- Keep this seat available until the experiment.
-- =====================================================

-- Session A and Session B commands are documented
-- separately in locking_note.md.

-- Final verification
SELECT
    f.FlightName,
    s.SeatNumber,
    s.SeatStatus,
    b.BookingID,
    b.BookingStatus
FROM seats s
JOIN flights f
    ON s.FlightID = f.FlightID
LEFT JOIN bookings b
    ON s.SeatID = b.SeatID
ORDER BY f.FlightID, s.SeatID;
