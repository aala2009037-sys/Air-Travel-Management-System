SET SERVEROUTPUT ON;

DROP TABLE flight CASCADE CONSTRAINTS;
DROP TABLE passenger CASCADE CONSTRAINTS;
DROP TABLE booking CASCADE CONSTRAINTS;
DROP TABLE payment CASCADE CONSTRAINTS;


-- 1. Creating Tables (DDL Operations)
CREATE TABLE flight (
    flight_name VARCHAR2(100),
    flight_id INT PRIMARY KEY,
    flight_code VARCHAR2(10) NOT NULL UNIQUE,
    departure_city VARCHAR2(50) NOT NULL,
    arrival_city VARCHAR2(50) NOT NULL,
    departure_time DATE,
    arrival_time DATE
);

CREATE TABLE passenger (
    passenger_id INT PRIMARY KEY,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) UNIQUE
);

CREATE TABLE booking (
    booking_id INT PRIMARY KEY,
    flight_id INT,
    passenger_id INT,
    booking_date DATE,
    seat_class VARCHAR2(20) CHECK (seat_class IN ('Economy', 'Business', 'First Class')),
    CONSTRAINT fk_booking_flight FOREIGN KEY (flight_id) REFERENCES flight(flight_id),
    CONSTRAINT fk_booking_passenger FOREIGN KEY (passenger_id) REFERENCES passenger(passenger_id)
);

CREATE TABLE payment (
    payment_id INT PRIMARY KEY,
    booking_id INT,
    amount NUMBER(10, 2),
    payment_date DATE,
    payment_method VARCHAR2(20) CHECK (payment_method IN ('Credit Card', 'Debit Card', 'PayPal')),
    CONSTRAINT fk_payment_booking FOREIGN KEY (booking_id) REFERENCES booking(booking_id)
);

-- 2. Inserting Data (DML Operations)
-- Insert data into flight table
INSERT INTO flight (flight_name, flight_id, flight_code, departure_city, arrival_city, departure_time, arrival_time)
VALUES ('Flight A', 1, 'F001', 'New York', 'London', TO_DATE('2024-12-05 10:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2024-12-05 20:00', 'YYYY-MM-DD HH24:MI'));
INSERT INTO flight (flight_name, flight_id, flight_code, departure_city, arrival_city, departure_time, arrival_time)
VALUES ('Flight B', 2, 'F002', 'Paris', 'Rome', TO_DATE('2024-12-05 09:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2024-12-05 11:30', 'YYYY-MM-DD HH24:MI'));
INSERT INTO flight (flight_name, flight_id, flight_code, departure_city, arrival_city, departure_time, arrival_time)
VALUES ('Flight C', 3, 'F003', 'Berlin', 'Amsterdam', TO_DATE('2024-12-05 08:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2024-12-05 10:30', 'YYYY-MM-DD HH24:MI'));
INSERT INTO flight (flight_name, flight_id, flight_code, departure_city, arrival_city, departure_time, arrival_time)
VALUES ('Flight D', 4, 'F004', 'New York', 'Toronto', TO_DATE('2024-12-06 12:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2024-12-06 14:00', 'YYYY-MM-DD HH24:MI'));
INSERT INTO flight (flight_name, flight_id, flight_code, departure_city, arrival_city, departure_time, arrival_time)
VALUES ('Flight E', 5, 'F005', 'Los Angeles', 'Tokyo', TO_DATE('2024-12-05 15:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2024-12-06 10:00', 'YYYY-MM-DD HH24:MI'));
INSERT INTO flight (flight_name, flight_id, flight_code, departure_city, arrival_city, departure_time, arrival_time)
VALUES ('Flight F', 6, 'F006', 'New York', 'Chicago', TO_DATE('2024-12-06 15:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2024-12-06 17:00', 'YYYY-MM-DD HH24:MI'));
INSERT INTO flight (flight_name, flight_id, flight_code, departure_city, arrival_city, departure_time, arrival_time)
VALUES ('Flight G', 7, 'F007', 'Toronto', 'Vancouver', TO_DATE('2024-12-07 08:00', 'YYYY-MM-DD HH24:MI'), TO_DATE('2024-12-07 12:00', 'YYYY-MM-DD HH24:MI'));

-- Insert data into passenger table
INSERT INTO passenger (passenger_id, first_name, last_name, email)
VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO passenger (passenger_id, first_name, last_name, email)
VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO passenger (passenger_id, first_name, last_name, email)
VALUES (3, 'Alice', 'Brown', 'alice.brown@example.com');
INSERT INTO passenger (passenger_id, first_name, last_name, email)
VALUES (4, 'Bob', 'Jones', 'bob.jones@example.com');
INSERT INTO passenger (passenger_id, first_name, last_name, email)
VALUES (5, 'Charlie', 'Taylor', 'charlie.taylor@example.com');
INSERT INTO passenger (passenger_id, first_name, last_name, email)
VALUES (6, 'Diana', 'Prince', 'diana.prince@example.com');
INSERT INTO passenger (passenger_id, first_name, last_name, email)
VALUES (7, 'Bruce', 'Wayne', NULL);


-- Insert data into booking table
INSERT INTO booking (booking_id, flight_id, passenger_id, booking_date, seat_class)
VALUES (1, 1, 1, TO_DATE('2024-12-01', 'YYYY-MM-DD'), 'Economy');
INSERT INTO booking (booking_id, flight_id, passenger_id, booking_date, seat_class)
VALUES (2, 2, 2, TO_DATE('2024-12-01', 'YYYY-MM-DD'), 'Business');
INSERT INTO booking (booking_id, flight_id, passenger_id, booking_date, seat_class)
VALUES (3, 3, 3, TO_DATE('2024-12-01', 'YYYY-MM-DD'), 'First Class');
INSERT INTO booking (booking_id, flight_id, passenger_id, booking_date, seat_class)
VALUES (4, 1, 4, TO_DATE('2024-12-01', 'YYYY-MM-DD'), 'Economy');
INSERT INTO booking (booking_id, flight_id, passenger_id, booking_date, seat_class)
VALUES (5, 4, 5, TO_DATE('2024-12-02', 'YYYY-MM-DD'), 'Business');
INSERT INTO booking (booking_id, flight_id, passenger_id, booking_date, seat_class)
VALUES (6, 6, 1, TO_DATE('2024-12-01', 'YYYY-MM-DD'), 'Economy');
INSERT INTO booking (booking_id, flight_id, passenger_id, booking_date, seat_class)
VALUES (7, 7, 2, TO_DATE('2024-12-01', 'YYYY-MM-DD'), 'First Class');


-- Insert data into payment table
INSERT INTO payment (payment_id, booking_id, amount, payment_date, payment_method)
VALUES (1, 1, 200.00, TO_DATE('2024-12-02', 'YYYY-MM-DD'), 'Credit Card');
INSERT INTO payment (payment_id, booking_id, amount, payment_date, payment_method)
VALUES (2, 2, 300.00, TO_DATE('2024-12-02', 'YYYY-MM-DD'), 'Debit Card');
INSERT INTO payment (payment_id, booking_id, amount, payment_date, payment_method)
VALUES (3, 3, 150.00, TO_DATE('2024-12-02', 'YYYY-MM-DD'), 'PayPal');
INSERT INTO payment (payment_id, booking_id, amount, payment_date, payment_method)
VALUES (4, 4, 220.00, TO_DATE('2024-12-03', 'YYYY-MM-DD'), 'Credit Card');
INSERT INTO payment (payment_id, booking_id, amount, payment_date, payment_method)
VALUES (5, 5, 250.00, TO_DATE('2024-12-03', 'YYYY-MM-DD'), 'Debit Card');
INSERT INTO payment (payment_id, booking_id, amount, payment_date, payment_method)
VALUES (6, 6, 120.00, TO_DATE('2024-12-03', 'YYYY-MM-DD'), 'PayPal');
INSERT INTO payment (payment_id, booking_id, amount, payment_date, payment_method)
VALUES (7, 7, 300.00, TO_DATE('2024-12-03', 'YYYY-MM-DD'), 'Credit Card');

-- SQL Operations

SELECT * FROM flight;
SELECT * FROM passenger;
SELECT * FROM booking;
SELECT * FROM payment;

-- 1. Update Flight Arrival Times:
UPDATE flight
SET arrival_time = TO_DATE('2024-12-06 14:30', 'YYYY-MM-DD HH24:MI')
WHERE flight_id = 3;

-- 2. Delete All Passengers with NULL Last Names:
DELETE FROM passenger
WHERE last_name IS NULL;

-- 3. View Passengers with Bookings:
SELECT DISTINCT p.first_name, p.last_name
FROM passenger p
JOIN booking b ON p.passenger_id = b.passenger_id;

-- 4. Find Flights Without Bookings Using a Subquery:
SELECT flight_name, flight_code
FROM flight
WHERE flight_id NOT IN (SELECT DISTINCT flight_id FROM booking);

-- 5. Get the Passenger with the Most Bookings:
SELECT passenger_id
FROM booking
GROUP BY passenger_id
HAVING COUNT(*) = (SELECT MAX(cnt) FROM (SELECT COUNT(*) AS cnt FROM booking GROUP BY passenger_id));

-- 6. Combine all cities:
SELECT departure_city AS city FROM flight 
UNION 
SELECT arrival_city AS city FROM flight;

-- 7. Retrieve passengers who have not made any bookings:
SELECT passenger_id, first_name, last_name
FROM passenger
MINUS
SELECT p.passenger_id, p.first_name, p.last_name
FROM passenger p
JOIN booking b ON p.passenger_id = b.passenger_id;


-- 8. Calculate the Duration of Flights:
SELECT flight_name, (arrival_time - departure_time) * 24 AS "Duration (hours)"
FROM flight;

-- 9. Select Flights Grouped by Departure City:
SELECT departure_city, COUNT(*) AS total_flights
FROM flight
GROUP BY departure_city;

-- 10. Calculate sum of all payment amounts:
SELECT SUM(amount) AS total_amount
FROM payment;

-- 11. Calculate Average Flight Duration:
SELECT AVG((arrival_time - departure_time) * 24) AS avg_duration
FROM flight;

-- 12. Find All Flights with Corresponding Bookings:
SELECT f.flight_name, b.booking_id
FROM flight f
INNER JOIN booking b ON f.flight_id = b.flight_id;

-- 13. Inner Join booking and passenger:
SELECT b.booking_id, p.first_name, p.last_name
FROM booking b
INNER JOIN passenger p ON b.passenger_id = p.passenger_id;

-- 14. Left Join flight and booking:
SELECT f.flight_name, b.booking_id
FROM flight f
LEFT JOIN booking b ON f.flight_id = b.flight_id;

-- 15. Cross Join flight and passenger:
SELECT f.flight_name, p.first_name
FROM flight f
CROSS JOIN passenger p;

-- 16. Add a CHECK Constraint
ALTER TABLE flight
ADD CONSTRAINT chk_departure_time CHECK (departure_time < arrival_time);

-- 17. Finding Departure cities with more than one flight:
SELECT departure_city, COUNT(*) AS flight_count
FROM flight
GROUP BY departure_city
HAVING COUNT(*) > 1;

-- 18. Add a new attribute:
ALTER TABLE passenger 
ADD gender VARCHAR2(10) DEFAULT 'Not Set';

-- PL/SQL Operations

-- 1. Retrieve Flight Details by City
DECLARE
    v_departure_city VARCHAR2(50) := 'New York';
    v_arrival_city VARCHAR2(50) := 'London';
BEGIN
    FOR rec IN (SELECT flight_name, flight_code, departure_time, arrival_time
                FROM flight
                WHERE departure_city = v_departure_city AND arrival_city = v_arrival_city) LOOP
        DBMS_OUTPUT.PUT_LINE('Flight: ' || rec.flight_name || ', Code: ' || rec.flight_code ||
                             ', Departure: ' || TO_CHAR(rec.departure_time, 'YYYY-MM-DD HH24:MI') ||
                             ', Arrival: ' || TO_CHAR(rec.arrival_time, 'YYYY-MM-DD HH24:MI'));
    END LOOP;
END;
/

-- 2. Check Seat Availability
DECLARE
    v_flight_id INT := 1;
    v_economy_count INT;
    v_business_count INT;
    v_first_class_count INT;
BEGIN
    SELECT COUNT(CASE WHEN seat_class = 'Economy' THEN 1 END),
           COUNT(CASE WHEN seat_class = 'Business' THEN 1 END),
           COUNT(CASE WHEN seat_class = 'First Class' THEN 1 END)
    INTO v_economy_count, v_business_count, v_first_class_count
    FROM booking
    WHERE flight_id = v_flight_id;
    
    DBMS_OUTPUT.PUT_LINE('Economy: ' || v_economy_count);
    DBMS_OUTPUT.PUT_LINE('Business: ' || v_business_count);
    DBMS_OUTPUT.PUT_LINE('First Class: ' || v_first_class_count);
END;
/

-- 3. Insert a New Passenger
BEGIN
    INSERT INTO passenger (passenger_id, first_name, last_name, email)
    VALUES (8, 'Clark', 'Kent', 'clark.kent@example.com');
    DBMS_OUTPUT.PUT_LINE('Passenger added successfully.');
END;
/

-- 4. Calculate Total Revenue for a Flight
CREATE OR REPLACE FUNCTION calculate_total_revenue(flight_id_input INT)
RETURN NUMBER
IS
    total_revenue NUMBER := 0;
BEGIN
    SELECT SUM(p.amount)
    INTO total_revenue
    FROM booking b
    JOIN payment p ON b.booking_id = p.booking_id
    WHERE b.flight_id = flight_id_input;

    RETURN NVL(total_revenue, 0);
END;
/

SELECT calculate_total_revenue(1) FROM dual;


-- 5. Update Booking Seat Class
BEGIN
    UPDATE booking
    SET seat_class = 'Business'
    WHERE booking_id = 1;

    DBMS_OUTPUT.PUT_LINE('Booking seat class updated successfully.');
END;
/

-- 6. Delete a Passenger
BEGIN
    DELETE FROM passenger
    WHERE passenger_id = 7;

    DBMS_OUTPUT.PUT_LINE('Passenger deleted successfully.');
END;
/

-- 7. Find Passengers Without Email
BEGIN
    FOR rec IN (SELECT first_name, last_name FROM passenger WHERE email IS NULL) LOOP
        DBMS_OUTPUT.PUT_LINE('Passenger: ' || rec.first_name || ' ' || rec.last_name || ' has no email.');
    END LOOP;
END;
/

-- 8. Retrieve All Bookings for a Passenger
DECLARE
    v_passenger_id INT := 1;
BEGIN
    FOR rec IN (SELECT b.booking_id, f.flight_name, b.booking_date, b.seat_class
                FROM booking b
                JOIN flight f ON b.flight_id = f.flight_id
                WHERE b.passenger_id = v_passenger_id) LOOP
        DBMS_OUTPUT.PUT_LINE('Booking ID: ' || rec.booking_id || ', Flight: ' || rec.flight_name ||
                             ', Date: ' || TO_CHAR(rec.booking_date, 'YYYY-MM-DD') || ', Class: ' || rec.seat_class);
    END LOOP;
END;
/

-- 9. Get Total Bookings by Class
DECLARE
    v_economy_count INT;
    v_business_count INT;
    v_first_class_count INT;
BEGIN
    SELECT COUNT(CASE WHEN seat_class = 'Economy' THEN 1 END),
           COUNT(CASE WHEN seat_class = 'Business' THEN 1 END),
           COUNT(CASE WHEN seat_class = 'First Class' THEN 1 END)
    INTO v_economy_count, v_business_count, v_first_class_count
    FROM booking;

    DBMS_OUTPUT.PUT_LINE('Economy Bookings: ' || v_economy_count);
    DBMS_OUTPUT.PUT_LINE('Business Bookings: ' || v_business_count);
    DBMS_OUTPUT.PUT_LINE('First Class Bookings: ' || v_first_class_count);
END;
/

-- 10. Calculate Total Payments by Passenger
DECLARE
    total_amount NUMBER;
BEGIN
    SELECT SUM(amount)
    INTO total_amount
    FROM payment p
    JOIN booking b ON p.booking_id = b.booking_id
    WHERE b.passenger_id = 1;

    DBMS_OUTPUT.PUT_LINE('Total payment for passenger ID 1: ' || total_amount);
END;
/

-- 11. Retrieve Flight Details by FLIGHT_CODE
CREATE OR REPLACE PROCEDURE get_flight_details(
    p_flight_code VARCHAR2
)
IS
    v_flight_name VARCHAR2(100);
    v_departure_city VARCHAR2(50);
    v_arrival_city VARCHAR2(50);
    v_departure_time DATE;
    v_arrival_time DATE;
BEGIN
    -- Retrieve flight details
    SELECT flight_name, departure_city, arrival_city, departure_time, arrival_time
    INTO v_flight_name, v_departure_city, v_arrival_city, v_departure_time, v_arrival_time
    FROM flight
    WHERE flight_code = p_flight_code;

    -- Display the details
    DBMS_OUTPUT.PUT_LINE('Flight Name: ' || v_flight_name);
    DBMS_OUTPUT.PUT_LINE('Departure City: ' || v_departure_city);
    DBMS_OUTPUT.PUT_LINE('Arrival City: ' || v_arrival_city);
    DBMS_OUTPUT.PUT_LINE('Departure Time: ' || TO_CHAR(v_departure_time, 'YYYY-MM-DD HH24:MI'));
    DBMS_OUTPUT.PUT_LINE('Arrival Time: ' || TO_CHAR(v_arrival_time, 'YYYY-MM-DD HH24:MI'));

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No flight found with the provided flight code.');
END;
/

ExEC get_flight_details('F001');








