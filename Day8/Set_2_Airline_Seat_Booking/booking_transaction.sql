USE day8_airline_booking;

-- Atomic seat booking. Run this block in one session.
START TRANSACTION;

SELECT seat_id,flight_id,seat_number,seat_status
FROM seats
WHERE seat_id=11
FOR UPDATE;

-- Continue only if the returned seat_status is AVAILABLE.
UPDATE seats
SET seat_status='BOOKED'
WHERE seat_id=11 AND seat_status='AVAILABLE';

SET @seat_updated=ROW_COUNT();

-- Insert booking only if @seat_updated = 1.
INSERT INTO bookings(flight_id,seat_id,passenger_id,fare)
SELECT 1,11,201,8500
WHERE @seat_updated=1;

-- If @seat_updated is 0, execute ROLLBACK instead of COMMIT.
SELECT @seat_updated AS seat_update_count;
COMMIT;

-- Verify final state.
SELECT * FROM seats WHERE seat_id=11;
SELECT * FROM bookings WHERE seat_id=11;

-- Two-session concurrency experiment:
-- Session A:
-- START TRANSACTION;
-- SELECT * FROM seats WHERE seat_id=12 FOR UPDATE;
-- Keep the transaction open.
--
-- Session B:
-- START TRANSACTION;
-- SELECT * FROM seats WHERE seat_id=12 FOR UPDATE;
-- Session B waits until Session A commits or rolls back.
--
-- Session A:
-- UPDATE seats SET seat_status='BOOKED' WHERE seat_id=12;
-- COMMIT;
--
-- Session B then obtains the lock and must re-check seat_status.
-- Since the seat is BOOKED, Session B must ROLLBACK and must not insert a booking.
