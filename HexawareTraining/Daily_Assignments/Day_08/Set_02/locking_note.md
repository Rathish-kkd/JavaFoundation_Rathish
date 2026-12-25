
# Day 8 – Set 2: Airline Seat Booking

**Database:** MySQL 8.4 LTS

## 1. Overview

This assignment focuses on implementing a reliable airline seat booking system using MySQL transactions and row-level locking.

The main objective is to prevent two customers from booking the same seat at the same time.

## 2. Topics Covered

- Transactions
- SELECT ... FOR UPDATE
- Row-level locking
- Concurrent transactions
- RANK()
- DENSE_RANK()
- Common Table Expressions (CTEs)
- SUM() OVER()
- Correlated Subqueries

## 3. Database Design

### Database Name

`AirlineBooking`

### Tables Created

**1. flights**

Stores flight information.

| Column | Description |
|---|---|
| FlightID | Unique flight identifier |
| FlightName | Flight name |
| Source | Departure location |
| Destination | Arrival location |
| FlightDate | Flight date |

**2. passengers**

Stores passenger information.

| Column | Description |
|---|---|
| PassengerID | Unique passenger identifier |
| PassengerName | Passenger name |
| Email | Passenger email |

**3. seats**

Stores flight seat information.

| Column | Description |
|---|---|
| SeatID | Unique seat identifier |
| FlightID | Flight reference |
| SeatNumber | Seat number |
| SeatStatus | Available or booked |

**4. bookings**

Stores confirmed booking details.

| Column | Description |
|---|---|
| BookingID | Unique booking identifier |
| PassengerID | Passenger reference |
| FlightID | Flight reference |
| SeatID | Selected seat |
| Fare | Ticket fare |
| BookingDate | Booking date and time |
| BookingStatus | Booking status |

A UNIQUE constraint on SeatID prevents multiple bookings for the same seat.

All tables use the InnoDB storage engine.

## 4. Sample Data

### Flights

| FlightID | FlightName | Source | Destination |
|---|---|---|---|
| 101 | Air India AI101 | Chennai | Delhi |
| 102 | IndiGo 6E202 | Coimbatore | Mumbai |

### Passengers

Five sample passengers were created:

- Rathish
- Arun
- Karthik
- Priya
- Divya

Eight seats were created across the two flights.

Sample booking records were inserted to support ranking and revenue analysis.

## 5. Task Implementation

### Task 1 – Atomic Seat Booking Transaction

Implemented a stored procedure named `BookSeat`.

The procedure performs the following operations:

1. Validates the passenger.
2. Starts a transaction.
3. Checks and locks the selected seat using SELECT ... FOR UPDATE.
4. Validates seat availability.
5. Inserts the booking record.
6. Updates the seat status to BOOKED.
7. Commits the transaction.

An EXIT HANDLER was included to execute ROLLBACK if an SQL exception occurs.

**Result:**

The booking record and seat status update are performed within the same transaction.

**Status:** Implementation prepared.

### Task 2 – Simultaneous Booking and Locking

A two-session experiment was designed using two MySQL Workbench sessions.

The experiment uses Seat 2C on Flight 102.

**Session A:**

```sql
USE AirlineBooking;

START TRANSACTION;

SELECT SeatID, SeatStatus
FROM seats
WHERE FlightID = 102
  AND SeatNumber = '2C'
FOR UPDATE;
```

Session A obtains a lock on the selected seat.

Complete the booking in Session A:

```sql
INSERT INTO bookings
(PassengerID, FlightID, SeatID, Fare, BookingStatus)
VALUES
(3, 102, 8, 5000.00, 'CONFIRMED');

UPDATE seats
SET SeatStatus = 'BOOKED'
WHERE SeatID = 8;

COMMIT;
```

**Session B:**

While Session A is holding the lock, execute:

```sql
USE AirlineBooking;

CALL BookSeat(4, 102, '2C', 5200.00);
```

Session B waits because Session A holds an exclusive row lock on the selected seat.

After Session A commits, Session B obtains the lock and reads the updated seat status.

Since the seat is already booked, Session B receives an error and its transaction is rolled back.

**Expected Observation:**

- Session A successfully books the seat.
- Session B waits for the lock.
- After Session A commits, Session B detects that the seat is booked.
- Only one booking is successful.

**Status:** Locking experiment documented.

### Task 3 – Passenger Ranking Using RANK() and DENSE_RANK()

Generated a passenger fare ranking report for each flight.

Implemented:

- RANK() to assign ranking positions based on fare.
- DENSE_RANK() to assign consecutive ranking positions.
- PARTITION BY FlightID to rank passengers separately for each flight.
- ORDER BY Fare DESC to display higher fares first.

**Difference between RANK() and DENSE_RANK():**

| Fare | RANK() | DENSE_RANK() |
|---:|---:|---:|
| 5000 | 1 | 1 |
| 4800 | 2 | 2 |
| 4500 | 3 | 3 |
| 4500 | 3 | 3 |
| 4000 | 5 | 4 |

**Result:**

Passengers were ranked according to their ticket fares for each flight.

### Task 4 – CTE and Running Revenue

Rewrote the passenger report using Common Table Expressions.

Implemented:

- WITH clause to create temporary named result sets.
- SUM() OVER() to calculate running revenue.
- PARTITION BY FlightID to calculate revenue separately for each flight.
- ORDER BY BookingDate and BookingID to maintain transaction order.

**Result:**

Generated a report showing passenger details, ticket fare and cumulative revenue for each flight.

### Task 5 – Correlated Subquery

Used a correlated subquery to identify passengers whose ticket fare is greater than the average fare of their respective flight.

The inner query calculates the average fare for the current flight.

The outer query compares each passenger's fare with that average.

**Result:**

Generated a list of passengers paying above-average fares on their respective flights.

## 6. Important SQL Concepts

| Concept | Purpose |
|---|---|
| START TRANSACTION | Starts a transaction |
| COMMIT | Saves transaction changes |
| ROLLBACK | Reverses transaction changes |
| SELECT FOR UPDATE | Locks selected rows |
| RANK() | Assigns ranking with gaps after ties |
| DENSE_RANK() | Assigns ranking without gaps |
| CTE | Creates temporary named query results |
| SUM() OVER() | Calculates running totals |
| Correlated Subquery | Uses values from the outer query |

## 7. Final Verification

The following checks are included in the SQL deliverables:

- Flight records verified.
- Passenger records verified.
- Seat availability verified.
- Booking records verified.
- Atomic booking transaction implemented.
- Duplicate seat booking protection included.
- Two-session locking behaviour documented.
- Passenger fare rankings generated.
- Running revenue calculated.
- Above-average fare passengers identified.

## 8. Deliverables

| File Name | Description |
|---|---|
| booking_transaction.sql | Database setup and Tasks 1 and 2 |
| ranking_report.sql | Tasks 3, 4 and 5 |
| locking_note.md | Task 2 locking experiment and observations |

## 9. Conclusion

Implemented an airline seat booking system using MySQL transactions and row-level locking.

Practised concurrent booking protection, passenger fare ranking, running revenue calculations and correlated subqueries.

The assignment demonstrates how database transactions and locking help maintain consistency when multiple users attempt to book the same seat.
