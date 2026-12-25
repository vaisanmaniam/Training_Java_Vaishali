USE day8_airline_booking;

-- Add sample bookings for ranking demonstrations (skip seat 11 if already booked).
INSERT IGNORE INTO bookings(flight_id,seat_id,passenger_id,fare,booking_status) VALUES
(1,12,202,8500,'CONFIRMED'),
(1,13,203,7200,'CONFIRMED'),
(2,21,204,9900,'CONFIRMED'),
(2,22,201,9900,'CONFIRMED');

-- RANK and DENSE_RANK: tied fares receive the same rank.
SELECT f.flight_number,p.passenger_name,b.fare,
       RANK() OVER(PARTITION BY b.flight_id ORDER BY b.fare DESC) AS fare_rank,
       DENSE_RANK() OVER(PARTITION BY b.flight_id ORDER BY b.fare DESC) AS dense_fare_rank
FROM bookings b
JOIN flights f ON f.flight_id=b.flight_id
JOIN passengers p ON p.passenger_id=b.passenger_id
WHERE b.booking_status='CONFIRMED'
ORDER BY f.flight_number,b.fare DESC;

-- CTE and running revenue total per flight.
WITH flight_fares AS (
 SELECT b.booking_id,b.flight_id,b.booking_time,b.fare,
        p.passenger_name
 FROM bookings b JOIN passengers p ON p.passenger_id=b.passenger_id
 WHERE b.booking_status='CONFIRMED'
)
SELECT f.flight_number,ff.passenger_name,ff.fare,
       SUM(ff.fare) OVER(
         PARTITION BY ff.flight_id
         ORDER BY ff.booking_time,ff.booking_id
         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_flight_revenue
FROM flight_fares ff JOIN flights f ON f.flight_id=ff.flight_id
ORDER BY f.flight_number,ff.booking_time,ff.booking_id;

-- Correlated subquery: passengers paying above their flight's average fare.
SELECT f.flight_number,p.passenger_name,b.fare
FROM bookings b
JOIN flights f ON f.flight_id=b.flight_id
JOIN passengers p ON p.passenger_id=b.passenger_id
WHERE b.booking_status='CONFIRMED'
  AND b.fare > (
    SELECT AVG(b2.fare)
    FROM bookings b2
    WHERE b2.flight_id=b.flight_id
      AND b2.booking_status='CONFIRMED'
  );
