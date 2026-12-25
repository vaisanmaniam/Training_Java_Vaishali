CREATE DATABASE IF NOT EXISTS day8_airline_booking;
USE day8_airline_booking;

CREATE TABLE flights (
  flight_id INT PRIMARY KEY,
  flight_number VARCHAR(20) NOT NULL UNIQUE,
  origin_city VARCHAR(60) NOT NULL,
  destination_city VARCHAR(60) NOT NULL,
  flight_date DATE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE seats (
  seat_id INT PRIMARY KEY,
  flight_id INT NOT NULL,
  seat_number VARCHAR(10) NOT NULL,
  seat_status ENUM('AVAILABLE','BOOKED') NOT NULL DEFAULT 'AVAILABLE',
  UNIQUE(flight_id,seat_number),
  FOREIGN KEY(flight_id) REFERENCES flights(flight_id)
) ENGINE=InnoDB;

CREATE TABLE passengers (
  passenger_id INT PRIMARY KEY,
  passenger_name VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE bookings (
  booking_id INT AUTO_INCREMENT PRIMARY KEY,
  flight_id INT NOT NULL,
  seat_id INT NOT NULL,
  passenger_id INT NOT NULL,
  fare DECIMAL(10,2) NOT NULL,
  booking_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  booking_status ENUM('CONFIRMED','CANCELLED') NOT NULL DEFAULT 'CONFIRMED',
  FOREIGN KEY(flight_id) REFERENCES flights(flight_id),
  FOREIGN KEY(seat_id) REFERENCES seats(seat_id),
  FOREIGN KEY(passenger_id) REFERENCES passengers(passenger_id),
  UNIQUE(seat_id),
  CHECK(fare >= 0)
) ENGINE=InnoDB;

INSERT INTO flights VALUES
(1,'HX101','Chennai','Delhi','2026-12-28'),
(2,'HX202','Coimbatore','Mumbai','2026-12-29');

INSERT INTO seats(seat_id,flight_id,seat_number,seat_status) VALUES
(11,1,'1A','AVAILABLE'),(12,1,'1B','AVAILABLE'),(13,1,'1C','AVAILABLE'),
(21,2,'2A','AVAILABLE'),(22,2,'2B','AVAILABLE');

INSERT INTO passengers VALUES
(201,'Arun Kumar'),(202,'Priya S'),(203,'Rahul M'),(204,'Sneha R');
