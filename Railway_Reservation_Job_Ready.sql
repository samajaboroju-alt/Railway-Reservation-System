-- =====================================================
-- PROJECT NAME : RAILWAY RESERVATION & AUTOMATION SYSTEM
-- PURPOSE      : JOB-READY MYSQL PORTFOLIO PROJECT
-- DATABASE     : MYSQL
-- TOTAL TABLES : 7
-- NOTE: Run this script once on a fresh MySQL database.
-- It does not drop your database or existing tables.
-- =====================================================


-- =====================================================
-- STEP 1: DATABASE CREATION
-- =====================================================

-- QUESTION 1:
-- Create a database named Railway_Reservation.

CREATE DATABASE IF NOT EXISTS Railway_Reservation;


-- =====================================================
-- STEP 2: SELECT DATABASE
-- =====================================================

-- QUESTION 2:
-- Select the Railway_Reservation database.

USE Railway_Reservation;


-- =====================================================
-- STEP 3: VERIFY DATABASE
-- =====================================================

-- QUESTION 3:
-- Display all available databases.

SHOW DATABASES;


-- =====================================================
-- STEP 4: PASSENGERS TABLE CREATION
-- =====================================================

-- QUESTION 4:
-- Create a table to store passenger details.

CREATE TABLE Passengers (
    passenger_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15),
    email VARCHAR(100),
    city VARCHAR(50)
);


-- VERIFY PASSENGERS TABLE

DESC Passengers;


-- =====================================================
-- STEP 5: INSERT PASSENGER DETAILS
-- =====================================================

-- QUESTION 5:
-- Insert 10 passenger records into the Passengers table.

INSERT INTO Passengers
(first_name, last_name, age, gender, phone, email, city)
VALUES
('Rahul', 'Sharma', 25, 'Male', '9876543210', 'rahul@gmail.com', 'Hyderabad'),

('Priya', 'Reddy', 22, 'Female', '9876543211', 'priya@gmail.com', 'Vijayawada'),

('Kiran', 'Kumar', 30, 'Male', '9876543212', 'kiran@gmail.com', 'Chennai'),

('Sneha', 'Patel', 27, 'Female', '9876543213', 'sneha@gmail.com', 'Mumbai'),

('Arjun', 'Rao', 35, 'Male', '9876543214', 'arjun@gmail.com', 'Bangalore'),

('Divya', 'Krishna', 24, 'Female', '9876543215', 'divya@gmail.com', 'Hyderabad'),

('Vikram', 'Singh', 40, 'Male', '9876543216', 'vikram@gmail.com', 'Delhi'),

('Anjali', 'Reddy', 29, 'Female', '9876543217', 'anjali@gmail.com', 'Guntur'),

('Suresh', 'Naidu', 45, 'Male', '9876543218', 'suresh@gmail.com', 'Tirupati'),

('Meena', 'Devi', 32, 'Female', '9876543219', 'meena@gmail.com', 'Warangal');


-- QUESTION 6:
-- Display all passenger records.

SELECT * FROM Passengers;


-- =====================================================
-- STEP 6: TRAINS TABLE CREATION
-- =====================================================

-- QUESTION 7:
-- Create a table to store railway train details.

CREATE TABLE Trains (
    train_id INT PRIMARY KEY AUTO_INCREMENT,
    train_number VARCHAR(10) UNIQUE NOT NULL,
    train_name VARCHAR(100) NOT NULL,
    train_type VARCHAR(30),
    source VARCHAR(50) NOT NULL,
    destination VARCHAR(50) NOT NULL,
    total_seats INT NOT NULL,
    available_seats INT NOT NULL
);


-- QUESTION 8:
-- Display the structure of the Trains table.

DESC Trains;


-- =====================================================
-- STEP 7: INSERT TRAIN DETAILS
-- =====================================================

-- QUESTION 9:
-- Insert 10 train records into the Trains table.

INSERT INTO Trains
(train_number, train_name, train_type, source, destination, total_seats, available_seats)
VALUES
('12727', 'Godavari Express', 'Express', 'Hyderabad', 'Visakhapatnam', 500, 500),

('12723', 'Telangana Express', 'Superfast', 'Hyderabad', 'New Delhi', 600, 600),

('12603', 'Charminar Express', 'Express', 'Chennai', 'Hyderabad', 450, 450),

('12759', 'Charminar Superfast', 'Superfast', 'Hyderabad', 'Chennai', 550, 550),

('12805', 'Janmabhoomi Express', 'Express', 'Visakhapatnam', 'Secunderabad', 500, 500),

('12625', 'Kerala Express', 'Superfast', 'New Delhi', 'Thiruvananthapuram', 600, 600),

('12739', 'Garib Rath Express', 'Express', 'Visakhapatnam', 'Secunderabad', 400, 400),

('12615', 'Grand Trunk Express', 'Superfast', 'Chennai', 'New Delhi', 650, 650),

('12701', 'Hussainsagar Express', 'Express', 'Mumbai', 'Hyderabad', 450, 450),

('12705', 'Intercity Express', 'Express', 'Guntur', 'Secunderabad', 400, 400);


-- QUESTION 10:
-- Display all train records.

SELECT * FROM Trains;


-- =====================================================
-- STEP 8: STATIONS TABLE CREATION
-- =====================================================

-- QUESTION 11:
-- Create a table to store railway station details.

CREATE TABLE Stations (
    station_id INT PRIMARY KEY AUTO_INCREMENT,
    station_code VARCHAR(10) UNIQUE NOT NULL,
    station_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL
);


-- QUESTION 12:
-- Display the structure of the Stations table.

DESC Stations;


-- =====================================================
-- STEP 9: INSERT STATION DETAILS
-- =====================================================

-- QUESTION 13:
-- Insert 10 railway station records.

INSERT INTO Stations
(station_code, station_name, city, state)
VALUES
('HYB', 'Hyderabad Deccan', 'Hyderabad', 'Telangana'),

('SC', 'Secunderabad Junction', 'Secunderabad', 'Telangana'),

('VSKP', 'Visakhapatnam Junction', 'Visakhapatnam', 'Andhra Pradesh'),

('BZA', 'Vijayawada Junction', 'Vijayawada', 'Andhra Pradesh'),

('MAS', 'Chennai Central', 'Chennai', 'Tamil Nadu'),

('SBC', 'Bengaluru City Junction', 'Bangalore', 'Karnataka'),

('NDLS', 'New Delhi Railway Station', 'Delhi', 'Delhi'),

('MMCT', 'Mumbai Central', 'Mumbai', 'Maharashtra'),

('GNT', 'Guntur Junction', 'Guntur', 'Andhra Pradesh'),

('TPTY', 'Tirupati Railway Station', 'Tirupati', 'Andhra Pradesh');


-- QUESTION 14:
-- Display all railway station records.

SELECT * FROM Stations;


-- =====================================================
-- STEP 10: ROUTES TABLE CREATION
-- =====================================================

-- QUESTION 15:
-- Create a table to store train route details.

CREATE TABLE Routes (
    route_id INT PRIMARY KEY AUTO_INCREMENT,
    train_id INT NOT NULL,
    station_id INT NOT NULL,
    stop_number INT NOT NULL,
    arrival_time TIME,
    departure_time TIME,
    distance_km DECIMAL(8,2),

    FOREIGN KEY (train_id) REFERENCES Trains(train_id),
    FOREIGN KEY (station_id) REFERENCES Stations(station_id)
);


-- QUESTION 16:
-- Display the structure of the Routes table.

DESC Routes;


-- =====================================================
-- STEP 11: INSERT TRAIN ROUTE DETAILS
-- =====================================================

-- QUESTION 17:
-- Insert route details for different trains.

INSERT INTO Routes
(train_id, station_id, stop_number, arrival_time, departure_time, distance_km)
VALUES
(1, 1, 1, NULL, '06:00:00', 0),
(1, 4, 2, '09:00:00', '09:10:00', 275),
(1, 3, 3, '13:00:00', NULL, 510),

(2, 1, 1, NULL, '08:00:00', 0),
(2, 2, 2, '08:30:00', '08:40:00', 10),
(2, 7, 3, '10:00:00', NULL, 1670),

(3, 5, 1, NULL, '07:00:00', 0),
(3, 2, 2, '17:00:00', '17:15:00', 630),
(3, 1, 3, '18:00:00', NULL, 650);


-- QUESTION 18:
-- Display all train route details.

SELECT * FROM Routes;


-- =====================================================
-- STEP 12: BOOKINGS TABLE CREATION
-- =====================================================

-- QUESTION 19:
-- Create a table to store railway ticket booking details.

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    passenger_id INT NOT NULL,
    train_id INT NOT NULL,
    journey_date DATE NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    seats_booked INT NOT NULL,
    total_fare DECIMAL(10,2) NOT NULL,
    booking_status VARCHAR(20) DEFAULT 'CONFIRMED',

    FOREIGN KEY (passenger_id) REFERENCES Passengers(passenger_id),
    FOREIGN KEY (train_id) REFERENCES Trains(train_id)
);


-- QUESTION 20:
-- Display the structure of the Bookings table.

DESC Bookings;


-- =====================================================
-- STEP 13: INSERT BOOKING DETAILS
-- =====================================================

-- QUESTION 21:
-- Insert 10 booking records into the Bookings table.

INSERT INTO Bookings
(passenger_id, train_id, journey_date, seats_booked, total_fare, booking_status)
VALUES
(1, 1, '2026-12-05', 2, 1200.00, 'CONFIRMED'),
(2, 2, '2026-12-06', 1, 850.00, 'CONFIRMED'),
(3, 3, '2026-12-07', 2, 1500.00, 'CONFIRMED'),
(4, 4, '2026-12-08', 1, 950.00, 'WAITING'),
(5, 5, '2026-12-09', 3, 2100.00, 'CONFIRMED'),
(6, 6, '2026-12-10', 1, 1800.00, 'CONFIRMED'),
(7, 7, '2026-12-11', 2, 1300.00, 'CANCELLED'),
(8, 8, '2026-12-12', 1, 1600.00, 'CONFIRMED'),
(9, 9, '2026-12-13', 2, 1100.00, 'WAITING'),
(10, 1, '2026-12-14', 1, 600.00, 'CONFIRMED');


-- QUESTION 22:
-- Display all booking records.

SELECT * FROM Bookings;


-- =====================================================
-- STEP 14: PAYMENTS TABLE CREATION
-- =====================================================

-- QUESTION 23:
-- Create a table to store railway payment details.

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    payment_amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30),
    payment_status VARCHAR(20) DEFAULT 'PENDING',
    transaction_id VARCHAR(50) UNIQUE,

    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);


-- QUESTION 24:
-- Display the structure of the Payments table.

DESC Payments;


-- =====================================================
-- STEP 15: INSERT PAYMENT DETAILS
-- =====================================================

-- QUESTION 25:
-- Insert payment records for railway bookings.

INSERT INTO Payments
(booking_id, payment_amount, payment_method, payment_status, transaction_id)
VALUES
(1, 1200.00, 'UPI', 'SUCCESS', 'TXN1001'),
(2, 850.00, 'CARD', 'SUCCESS', 'TXN1002'),
(3, 1500.00, 'NET BANKING', 'SUCCESS', 'TXN1003'),
(4, 950.00, 'UPI', 'PENDING', 'TXN1004'),
(5, 2100.00, 'CARD', 'SUCCESS', 'TXN1005'),
(6, 1800.00, 'UPI', 'SUCCESS', 'TXN1006'),
(7, 1300.00, 'CARD', 'FAILED', 'TXN1007'),
(8, 1600.00, 'NET BANKING', 'SUCCESS', 'TXN1008'),
(9, 1100.00, 'UPI', 'PENDING', 'TXN1009'),
(10, 600.00, 'CARD', 'SUCCESS', 'TXN1010');


-- QUESTION 26:
-- Display all payment records.

SELECT * FROM Payments;


-- =====================================================
-- STEP 16: SELECT & WHERE QUERIES
-- =====================================================

-- QUESTION 27:
-- Display all passenger details.

SELECT * FROM Passengers;


-- QUESTION 28:
-- Display passenger names and cities.

SELECT first_name, last_name, city
FROM Passengers;


-- QUESTION 29:
-- Find passengers who belong to Hyderabad.

SELECT *
FROM Passengers
WHERE city = 'Hyderabad';


-- QUESTION 30:
-- Find passengers whose age is greater than 30.

SELECT *
FROM Passengers
WHERE age > 30;


-- QUESTION 31:
-- Display all female passengers.

SELECT *
FROM Passengers
WHERE gender = 'Female';


-- =====================================================
-- STEP 17: ORDER BY & LIMIT
-- =====================================================

-- QUESTION 32:
-- Display passengers in ascending order based on age.

SELECT *
FROM Passengers
ORDER BY age ASC;


-- QUESTION 33:
-- Display passengers in descending order based on age.

SELECT *
FROM Passengers
ORDER BY age DESC;


-- QUESTION 34:
-- Find the top 5 oldest passengers.

SELECT *
FROM Passengers
ORDER BY age DESC
LIMIT 5;


-- QUESTION 35:
-- Display the first 5 passenger records.

SELECT *
FROM Passengers
LIMIT 5;


-- QUESTION 36:
-- Sort passengers alphabetically by first name.

SELECT *
FROM Passengers
ORDER BY first_name ASC;

-- =====================================================
-- STEP 18: AGGREGATE FUNCTIONS
-- =====================================================

-- QUESTION 37:
-- Find the total number of passengers.

SELECT COUNT(*) AS Total_Passengers
FROM Passengers;


-- QUESTION 38:
-- Find the total number of bookings.

SELECT COUNT(*) AS Total_Bookings
FROM Bookings;


-- QUESTION 39:
-- Calculate the total booking revenue.

SELECT SUM(total_fare) AS Total_Revenue
FROM Bookings;


-- QUESTION 40:
-- Calculate the average booking fare.

SELECT AVG(total_fare) AS Average_Fare
FROM Bookings;


-- QUESTION 41:
-- Find the highest booking fare.

SELECT MAX(total_fare) AS Highest_Fare
FROM Bookings;


-- QUESTION 42:
-- Find the lowest booking fare.

SELECT MIN(total_fare) AS Lowest_Fare
FROM Bookings;


-- =====================================================
-- STEP 19: GROUP BY AND HAVING
-- =====================================================

-- QUESTION 43:
-- Find the total bookings for each train.

SELECT 
    train_id,
    COUNT(*) AS Total_Bookings
FROM Bookings
GROUP BY train_id;


-- QUESTION 44:
-- Find the total bookings for each booking status.

SELECT 
    booking_status,
    COUNT(*) AS Total_Bookings
FROM Bookings
GROUP BY booking_status;


-- QUESTION 45:
-- Calculate total revenue for each train.

SELECT 
    train_id,
    SUM(total_fare) AS Total_Revenue
FROM Bookings
GROUP BY train_id;


-- QUESTION 46:
-- Find the number of passengers in each city.

SELECT 
    city,
    COUNT(*) AS Total_Passengers
FROM Passengers
GROUP BY city;


-- QUESTION 47:
-- Find trains that have more than one booking.

SELECT 
    train_id,
    COUNT(*) AS Total_Bookings
FROM Bookings
GROUP BY train_id
HAVING COUNT(*) > 1;


-- QUESTION 48:
-- Find booking statuses that have more than two bookings.

SELECT 
    booking_status,
    COUNT(*) AS Total_Bookings
FROM Bookings
GROUP BY booking_status
HAVING COUNT(*) > 2;


-- =====================================================
-- STEP 20: INNER JOIN
-- =====================================================

-- QUESTION 49:
-- Display passenger names along with their booking details.

SELECT
    p.passenger_id,
    p.first_name,
    p.last_name,
    b.booking_id,
    b.journey_date,
    b.seats_booked,
    b.total_fare,
    b.booking_status
FROM Passengers p
INNER JOIN Bookings b
    ON p.passenger_id = b.passenger_id;
    
    
    
    -- =====================================================
-- STEP 21: MULTIPLE TABLE INNER JOIN
-- =====================================================

-- QUESTION 50:
-- Display passenger details along with train and booking information.

SELECT
    p.passenger_id,
    p.first_name,
    p.last_name,
    t.train_number,
    t.train_name,
    t.source,
    t.destination,
    b.journey_date,
    b.seats_booked,
    b.total_fare,
    b.booking_status
FROM Passengers p
INNER JOIN Bookings b
    ON p.passenger_id = b.passenger_id
INNER JOIN Trains t
    ON b.train_id = t.train_id;
    
    
    
-- =====================================================
-- STEP 22: LEFT JOIN
-- =====================================================

-- QUESTION 51:
-- Display all passengers and their booking details,
-- including passengers who have not made any bookings.

SELECT
    p.passenger_id,
    p.first_name,
    p.last_name,
    b.booking_id,
    b.journey_date,
    b.total_fare,
    b.booking_status
FROM Passengers p
LEFT JOIN Bookings b
    ON p.passenger_id = b.passenger_id;


-- =====================================================
-- STEP 23: FIND PASSENGERS WITHOUT BOOKINGS
-- =====================================================

-- QUESTION 52:
-- Find passengers who have never booked a train ticket.

SELECT
    p.passenger_id,
    p.first_name,
    p.last_name,
    p.city
FROM Passengers p
LEFT JOIN Bookings b
    ON p.passenger_id = b.passenger_id
WHERE b.booking_id IS NULL;

-- =====================================================
-- STEP 24: RIGHT JOIN
-- =====================================================

-- QUESTION 53:
-- Display all booking records along with passenger details.

SELECT
    p.passenger_id,
    p.first_name,
    p.last_name,
    b.booking_id,
    b.journey_date,
    b.total_fare,
    b.booking_status
FROM Passengers p
RIGHT JOIN Bookings b
    ON p.passenger_id = b.passenger_id;
    
    
    -- =====================================================
-- STEP 25: PAYMENT AND BOOKING ANALYSIS
-- =====================================================

-- QUESTION 54:
-- Display passenger details along with booking and payment information.

SELECT
    p.first_name,
    p.last_name,
    b.booking_id,
    b.total_fare,
    pay.payment_amount,
    pay.payment_method,
    pay.payment_status
FROM Passengers p
INNER JOIN Bookings b
    ON p.passenger_id = b.passenger_id
INNER JOIN Payments pay
    ON b.booking_id = pay.booking_id;
    
    
    
    -- =====================================================
-- STEP 26: PAYMENT STATUS ANALYSIS
-- =====================================================

-- QUESTION 55:
-- Count the number of payments for each payment status.

SELECT
    payment_status,
    COUNT(*) AS Total_Payments
FROM Payments
GROUP BY payment_status;


-- QUESTION 56:
-- Calculate total payment amount for each payment status.

SELECT
    payment_status,
    SUM(payment_amount) AS Total_Amount
FROM Payments
GROUP BY payment_status;


-- QUESTION 57:
-- Display all failed payment transactions.

SELECT
    payment_id,
    booking_id,
    payment_amount,
    payment_method,
    payment_status,
    transaction_id
FROM Payments
WHERE payment_status = 'FAILED';


-- =====================================================
-- STEP 27: SUBQUERIES
-- =====================================================

-- QUESTION 58:
-- Find bookings where the fare is greater than the average fare.

SELECT
    booking_id,
    passenger_id,
    total_fare
FROM Bookings
WHERE total_fare > (
    SELECT AVG(total_fare)
    FROM Bookings
);


-- =====================================================
-- STEP 28: SUBQUERY WITH MAX()
-- =====================================================

-- QUESTION 59:
-- Find the booking with the highest ticket fare.

SELECT
    booking_id,
    passenger_id,
    train_id,
    total_fare,
    booking_status
FROM Bookings
WHERE total_fare = (
    SELECT MAX(total_fare)
    FROM Bookings
);


-- =====================================================
-- STEP 29: CORRELATED SUBQUERY
-- =====================================================

-- QUESTION 60:
-- Find bookings whose fare is greater than
-- the average fare of their respective train.

SELECT
    b.booking_id,
    b.train_id,
    b.passenger_id,
    b.total_fare
FROM Bookings b
WHERE b.total_fare > (
    SELECT AVG(b2.total_fare)
    FROM Bookings b2
    WHERE b2.train_id = b.train_id
);


-- =====================================================
-- STEP 30: CASE STATEMENT
-- =====================================================

-- QUESTION 61:
-- Classify bookings based on ticket fare.

SELECT
    booking_id,
    passenger_id,
    total_fare,
    CASE
        WHEN total_fare >= 1800 THEN 'High Fare'
        WHEN total_fare >= 1000 THEN 'Medium Fare'
        ELSE 'Low Fare'
    END AS Fare_Category
FROM Bookings;


-- =====================================================
-- STEP 31: FARE CATEGORY ANALYSIS
-- =====================================================

-- QUESTION 62:
-- Count bookings in each fare category.

SELECT
    CASE
        WHEN total_fare >= 1800 THEN 'High Fare'
        WHEN total_fare >= 1000 THEN 'Medium Fare'
        ELSE 'Low Fare'
    END AS Fare_Category,
    COUNT(*) AS Total_Bookings
FROM Bookings
GROUP BY Fare_Category;


-- QUESTION 63:
-- Calculate total revenue for each fare category.

SELECT
    CASE
        WHEN total_fare >= 1800 THEN 'High Fare'
        WHEN total_fare >= 1000 THEN 'Medium Fare'
        ELSE 'Low Fare'
    END AS Fare_Category,
    SUM(total_fare) AS Total_Revenue
FROM Bookings
GROUP BY Fare_Category;


-- =====================================================
-- STEP 32: DATE FUNCTIONS
-- =====================================================

-- QUESTION 64:
-- Display booking date and extract the journey year.

SELECT
    booking_id,
    journey_date,
    YEAR(journey_date) AS Journey_Year
FROM Bookings;


-- QUESTION 65:
-- Display bookings for December 2026.

SELECT
    booking_id,
    passenger_id,
    journey_date,
    total_fare
FROM Bookings
WHERE YEAR(journey_date) = 2026
AND MONTH(journey_date) = 12;


-- QUESTION 66:
-- Count bookings for each journey month.

SELECT
    MONTHNAME(journey_date) AS Journey_Month,
    COUNT(*) AS Total_Bookings
FROM Bookings
GROUP BY MONTH(journey_date), MONTHNAME(journey_date);


-- QUESTION 67:
-- Find the earliest and latest journey dates.

SELECT
    MIN(journey_date) AS First_Journey,
    MAX(journey_date) AS Last_Journey
FROM Bookings;


-- =====================================================
-- STEP 33: COMMON TABLE EXPRESSIONS (CTE)
-- =====================================================

-- QUESTION 68:
-- Find bookings with fares greater than average fare.

WITH Average_Fare AS (
    SELECT AVG(total_fare) AS Avg_Fare
    FROM Bookings
)
SELECT
    booking_id,
    passenger_id,
    total_fare
FROM Bookings
WHERE total_fare > (
    SELECT Avg_Fare
    FROM Average_Fare
);


-- =====================================================
-- STEP 34: CTE WITH JOIN
-- =====================================================

-- QUESTION 69:
-- Generate a train-wise booking and revenue report.

WITH Train_Summary AS (
    SELECT
        train_id,
        COUNT(*) AS Total_Bookings,
        SUM(total_fare) AS Total_Revenue
    FROM Bookings
    GROUP BY train_id
)
SELECT
    t.train_id,
    t.train_name,
    COALESCE(ts.Total_Bookings, 0) AS Total_Bookings,
    COALESCE(ts.Total_Revenue, 0) AS Total_Revenue
FROM Trains t
LEFT JOIN Train_Summary ts
    ON t.train_id = ts.train_id;
    
    
    
    -- =====================================================
-- STEP 35: WINDOW FUNCTIONS
-- =====================================================

-- QUESTION 70:
-- Assign a unique row number to bookings based on highest fare.

SELECT
    booking_id,
    passenger_id,
    total_fare,
    ROW_NUMBER() OVER (
        ORDER BY total_fare DESC
    ) AS Booking_Rank
FROM Bookings;
    


-- =====================================================
-- STEP 36: RANK FUNCTION
-- =====================================================

-- QUESTION 71:
-- Rank bookings based on total fare from highest to lowest.

SELECT
    booking_id,
    passenger_id,
    total_fare,
    RANK() OVER (
        ORDER BY total_fare DESC
    ) AS Fare_Rank
FROM Bookings;


-- =====================================================
-- STEP 37: DENSE_RANK FUNCTION
-- =====================================================

-- QUESTION 72:
-- Rank bookings based on total fare using DENSE_RANK.

SELECT
    booking_id,
    passenger_id,
    total_fare,
    DENSE_RANK() OVER (
        ORDER BY total_fare DESC
    ) AS Fare_Rank
FROM Bookings;


-- =====================================================
-- STEP 38: PARTITION BY
-- =====================================================

-- QUESTION 73:
-- Rank bookings separately for each train based on total fare.

SELECT
    booking_id,
    train_id,
    passenger_id,
    total_fare,
    RANK() OVER (
        PARTITION BY train_id
        ORDER BY total_fare DESC
    ) AS Train_Wise_Rank
FROM Bookings;


-- =====================================================
-- STEP 39: LAG FUNCTION
-- =====================================================

-- QUESTION 74:
-- Display each booking fare along with the previous booking fare.

SELECT
    booking_id,
    journey_date,
    total_fare,
    LAG(total_fare) OVER (
        ORDER BY journey_date
    ) AS Previous_Booking_Fare
FROM Bookings;


-- =====================================================
-- STEP 40: LEAD FUNCTION
-- =====================================================

-- QUESTION 75:
-- Display each booking fare along with the next booking fare.

SELECT
    booking_id,
    journey_date,
    total_fare,
    LEAD(total_fare) OVER (
        ORDER BY journey_date
    ) AS Next_Booking_Fare
FROM Bookings;


-- =====================================================
-- STEP 41: CREATE VIEW
-- =====================================================

-- QUESTION 76:
-- Create a view containing passenger and booking details.

CREATE VIEW Passenger_Booking_Report AS
SELECT
    p.passenger_id,
    p.first_name,
    p.last_name,
    p.city,
    b.booking_id,
    b.journey_date,
    b.seats_booked,
    b.total_fare,
    b.booking_status
FROM Passengers p
INNER JOIN Bookings b
    ON p.passenger_id = b.passenger_id;


-- QUESTION 77:
-- Retrieve all records from the view.

SELECT *
FROM Passenger_Booking_Report;


-- QUESTION 78:
-- Find confirmed bookings using the view.

SELECT *
FROM Passenger_Booking_Report
WHERE booking_status = 'CONFIRMED';


-- =====================================================
-- STEP 42: STORED PROCEDURES
-- =====================================================

-- QUESTION 79:
-- Create a procedure to retrieve bookings using passenger ID.

DELIMITER //

CREATE PROCEDURE Get_Passenger_Bookings(
    IN p_passenger_id INT
)
BEGIN
    SELECT
        p.passenger_id,
        p.first_name,
        p.last_name,
        b.booking_id,
        b.journey_date,
        b.total_fare,
        b.booking_status
    FROM Passengers p
    INNER JOIN Bookings b
        ON p.passenger_id = b.passenger_id
    WHERE p.passenger_id = p_passenger_id;
END //

DELIMITER ;


-- QUESTION 80:
-- Execute the procedure for passenger ID 1.

CALL Get_Passenger_Bookings(1);


-- =====================================================
-- STEP 43: STORED PROCEDURE WITH INSERT
-- =====================================================

-- QUESTION 81:
-- Create a procedure to insert a new train booking.

DELIMITER //

CREATE PROCEDURE Add_New_Booking(
    IN p_passenger_id INT,
    IN p_train_id INT,
    IN p_journey_date DATE,
    IN p_seats_booked INT,
    IN p_total_fare DECIMAL(10,2)
)
BEGIN
    INSERT INTO Bookings (
        passenger_id,
        train_id,
        journey_date,
        seats_booked,
        total_fare,
        booking_status
    )
    VALUES (
        p_passenger_id,
        p_train_id,
        p_journey_date,
        p_seats_booked,
        p_total_fare,
        'CONFIRMED'
    );
END //

DELIMITER ;


-- QUESTION 82:
-- Add a new booking for passenger ID 1 and train ID 1.

CALL Add_New_Booking(
    1,
    1,
    '2026-12-20',
    2,
    1200.00
);


-- QUESTION 83:
-- Verify the newly inserted booking.

SELECT *
FROM Bookings
WHERE journey_date = '2026-12-20';


-- =====================================================
-- STEP 44: TRIGGER - AUTOMATIC SEAT MANAGEMENT
-- =====================================================

-- QUESTION 84:
-- Automatically reduce available seats after a new booking.


DROP TRIGGER IF EXISTS After_Booking_Insert;
DELIMITER //

CREATE TRIGGER After_Booking_Insert
AFTER INSERT ON Bookings
FOR EACH ROW
BEGIN
    IF NEW.booking_status = 'CONFIRMED' THEN
        UPDATE Trains
        SET available_seats = available_seats - NEW.seats_booked
        WHERE train_id = NEW.train_id;
    END IF;
END //

DELIMITER ;


-- =====================================================
-- STEP 45: SYNCHRONIZE TRAIN SEAT AVAILABILITY
-- =====================================================

-- QUESTION 85:
-- Update available seats based on confirmed bookings.

UPDATE Trains t
SET available_seats = total_seats - COALESCE(
    (
        SELECT SUM(b.seats_booked)
        FROM Bookings b
        WHERE b.train_id = t.train_id
        AND b.booking_status = 'CONFIRMED'
    ),
    0
);


-- QUESTION 86:
-- Verify total seats and available seats for each train.

SELECT
    train_id,
    train_name,
    total_seats,
    available_seats
FROM Trains;


SHOW TRIGGERS;


SELECT
    train_id,
    train_name,
    total_seats,
    available_seats
FROM Trains
WHERE train_id = 1;


SELECT
    booking_id,
    passenger_id,
    seats_booked,
    booking_status
FROM Bookings
WHERE train_id = 1;

SELECT
    SUM(seats_booked) AS Confirmed_Seats
FROM Bookings
WHERE train_id = 1
AND booking_status = 'CONFIRMED';


INSERT INTO Bookings (
    passenger_id,
    train_id,
    journey_date,
    seats_booked,
    total_fare,
    booking_status
)
VALUES (
    1,
    1,
    '2026-12-25',
    2,
    1200.00,
    'CONFIRMED'
);

SELECT
    train_name,
    total_seats,
    available_seats
FROM Trains
WHERE train_id = 1;


SELECT
    train_id,
    train_name,
    total_seats,
    available_seats
FROM Trains
WHERE train_id = 1;


-- =====================================================
-- STEP 46: AUTOMATIC SEAT RELEASE TRIGGER
-- =====================================================

-- Business Requirement:
-- Customer booking cancel chesinappudu seats automatic ga release avvali.

-- QUESTION 87:
-- Create an AFTER UPDATE Trigger for Booking Cancellation


DROP TRIGGER IF EXISTS After_Booking_Cancel;
DELIMITER //

CREATE TRIGGER After_Booking_Cancel
AFTER UPDATE ON Bookings
FOR EACH ROW
BEGIN
    IF OLD.booking_status = 'CONFIRMED'
       AND NEW.booking_status = 'CANCELLED' THEN
        UPDATE Trains
        SET available_seats = available_seats + OLD.seats_booked
        WHERE train_id = OLD.train_id;
    END IF;
END //

DELIMITER ;


-- QUESTION 88:
-- Create Cancellation Trigger


-- =====================================================
-- STEP 47: TEST BOOKING CANCELLATION
-- =====================================================

-- QUESTION 89:
-- Check Godavari Express Available Seats

SELECT
    train_id,
    train_name,
    total_seats,
    available_seats
FROM Trains
WHERE train_id = 1;


-- =====================================================
-- STEP 48: TEST BOOKING CANCELLATION
-- =====================================================

-- QUESTION 90:
-- Cancel a Confirmed Booking

UPDATE Bookings
SET booking_status = 'CANCELLED'
WHERE booking_id = 12
AND booking_status = 'CONFIRMED';


-- =====================================================
-- STEP 49: TEST BOOKING CANCELLATION
-- =====================================================

-- QUESTION 91:
-- Verify Available Seats After Cancellation

SELECT
    train_id,
    train_name,
    total_seats,
    available_seats
FROM Trains
WHERE train_id = 1;


-- QUESTION 92:
-- Validate Available Seats Before Booking


DROP TRIGGER IF EXISTS Before_Booking_Insert;
DELIMITER //

CREATE TRIGGER Before_Booking_Insert
BEFORE INSERT ON Bookings
FOR EACH ROW
BEGIN
    IF NEW.booking_status = 'CONFIRMED' THEN
        IF NEW.seats_booked <= 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Seats booked must be greater than zero';
        ELSEIF NEW.seats_booked > (
            SELECT available_seats
            FROM Trains
            WHERE train_id = NEW.train_id
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Not enough available seats';
        END IF;
    END IF;
END //

DELIMITER ;


-- QUESTION 93:
-- Remove Existing Validation Trigger

-- QUESTION 94:
-- Create Seat Validation Trigger


-- =====================================================
-- STEP 50: TEST OVERBOOKING VALIDATION
-- =====================================================

-- QUESTION 95:
-- Try Booking More Seats Than Available

-- Intentional error test: remove the comment and run separately to verify the trigger.
-- INSERT INTO Bookings (
--     passenger_id,
--     train_id,
--     journey_date,
--     seats_booked,
--     total_fare,
--     booking_status
-- )
-- VALUES (
--     1,
--     1,
--     '2026-12-30',
--     600,
--     360000.00,
--     'CONFIRMED'
-- );
-- =====================================================
-- STEP 51: BOOKING STATUS AUTOMATION
-- =====================================================

-- QUESTION 96:
-- Create Booking Status Update Trigger


-- =====================================================
-- STEP 52: VALIDATE BOOKING STATUS CHANGES
-- =====================================================

-- Business Requirement:
-- WAITING booking ni CONFIRMED ga marchinappudu seats available unnayo check cheyyali.

DROP TRIGGER IF EXISTS Before_Booking_Update;
DELIMITER //

CREATE TRIGGER Before_Booking_Update
BEFORE UPDATE ON Bookings
FOR EACH ROW
BEGIN
    IF OLD.booking_status <> 'CONFIRMED'
       AND NEW.booking_status = 'CONFIRMED' THEN
        IF NEW.seats_booked <= 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Seats booked must be greater than zero';
        ELSEIF NEW.seats_booked > (
            SELECT available_seats
            FROM Trains
            WHERE train_id = NEW.train_id
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Not enough available seats';
        END IF;
    END IF;
END //

DELIMITER ;


DROP TRIGGER IF EXISTS After_Booking_Status_Update;
DELIMITER //

CREATE TRIGGER After_Booking_Status_Update
AFTER UPDATE ON Bookings
FOR EACH ROW
BEGIN
    IF OLD.booking_status = 'CONFIRMED'
       AND NEW.booking_status = 'WAITING' THEN
        UPDATE Trains
        SET available_seats = available_seats + OLD.seats_booked
        WHERE train_id = OLD.train_id;

    ELSEIF OLD.booking_status = 'WAITING'
       AND NEW.booking_status = 'CONFIRMED' THEN
        UPDATE Trains
        SET available_seats = available_seats - NEW.seats_booked
        WHERE train_id = NEW.train_id;
    END IF;
END //

DELIMITER ;


-- QUESTION 97:
-- Automatically Update Payment Status


DROP TRIGGER IF EXISTS After_Booking_Cancel_Payment;
DELIMITER //

CREATE TRIGGER After_Booking_Cancel_Payment
AFTER UPDATE ON Bookings
FOR EACH ROW
BEGIN
    IF OLD.booking_status = 'CONFIRMED'
       AND NEW.booking_status = 'CANCELLED' THEN
        UPDATE Payments
        SET payment_status = 'REFUNDED'
        WHERE booking_id = NEW.booking_id
          AND payment_status = 'SUCCESS';
    END IF;
END //

DELIMITER ;


-- QUESTION 98:
-- Create Payment Refund Trigger


-- =====================================================
-- STEP 53: AUDIT LOG TABLE
-- =====================================================

-- QUESTION 99:
-- Create Audit Logs Table

CREATE TABLE Audit_Logs (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    changed_at DATETIME DEFAULT CURRENT_TIMESTAMP
);


-- =====================================================
-- STEP 54: AUDIT LOG AUTOMATION
-- =====================================================

-- QUESTION 100:
-- Create Booking Audit Trigger

DELIMITER //

CREATE TRIGGER After_Booking_Audit
AFTER UPDATE ON Bookings
FOR EACH ROW
BEGIN
    IF OLD.booking_status <> NEW.booking_status THEN

        INSERT INTO Audit_Logs (
            booking_id,
            old_status,
            new_status
        )
        VALUES (
            NEW.booking_id,
            OLD.booking_status,
            NEW.booking_status
        );

    END IF;
END //

DELIMITER ;


-- =====================================================
-- STEP 55: TRANSACTION ROLLBACK
-- =====================================================

-- QUESTION 101:
-- Rollback Transaction

START TRANSACTION;

UPDATE Trains
SET available_seats = available_seats - 1
WHERE train_id = 1;

ROLLBACK;


-- =====================================================
-- STEP 56: FINAL BUSINESS REPORTS
-- =====================================================

-- QUESTION 102:
-- Confirmed Booking Fare Report
-- Note: This is confirmed booking fare, not necessarily collected payment.

SELECT
    t.train_name,
    COUNT(b.booking_id) AS Total_Bookings,
    SUM(b.seats_booked) AS Total_Seats_Booked,
    SUM(b.total_fare) AS Total_Revenue
FROM Trains t
INNER JOIN Bookings b
    ON t.train_id = b.train_id
WHERE b.booking_status = 'CONFIRMED'
GROUP BY t.train_id, t.train_name
ORDER BY Total_Revenue DESC;


-- =====================================================
-- STEP 57: FINAL BUSINESS REPORTS
-- =====================================================

-- QUESTION 103:
-- Payment Status Summary
-- This report shows payment records and their actual payment statuses.

SELECT
    payment_status,
    COUNT(payment_id) AS Total_Payments,
    SUM(payment_amount) AS Total_Amount
FROM Payments
GROUP BY payment_status
ORDER BY Total_Amount DESC;


-- =====================================================
-- STEP 58: FINAL BUSINESS REPORTS
-- =====================================================

-- QUESTION 104:
-- Passenger-Wise Confirmed Booking Fare Report

SELECT
    p.passenger_id,
    CONCAT(p.first_name, ' ', p.last_name) AS Passenger_Name,
    COUNT(b.booking_id) AS Total_Bookings,
    SUM(b.total_fare) AS Confirmed_Booking_Fare
FROM Passengers p
INNER JOIN Bookings b
    ON p.passenger_id = b.passenger_id
WHERE b.booking_status = 'CONFIRMED'
GROUP BY p.passenger_id, p.first_name, p.last_name
ORDER BY Confirmed_Booking_Fare DESC;


-- =====================================================
-- STEP 59: FINAL BUSINESS REPORTS
-- =====================================================

-- QUESTION 105:
-- Train-Wise Booking Status Report

SELECT
    t.train_name,
    b.booking_status,
    COUNT(b.booking_id) AS Total_Bookings
FROM Trains t
INNER JOIN Bookings b
    ON t.train_id = b.train_id
GROUP BY t.train_name, b.booking_status
ORDER BY t.train_name;


-- =====================================================
-- FINAL DATA CONSISTENCY CHECK: SYNCHRONIZE AVAILABLE SEATS
-- =====================================================

-- Confirmed bookings ni base chesukoni available seats ni correct ga sync chestundi.

UPDATE Trains t
SET available_seats = t.total_seats - COALESCE(
    (
        SELECT SUM(b.seats_booked)
        FROM Bookings b
        WHERE b.train_id = t.train_id
          AND b.booking_status = 'CONFIRMED'
    ),
    0
);


-- =====================================================
-- STEP 60: PROJECT FINAL VERIFICATION
-- =====================================================

-- QUESTION 106:
-- Verify Table Record Counts

SELECT 'Passengers' AS Table_Name, COUNT(*) AS Total_Records FROM Passengers
UNION ALL
SELECT 'Trains', COUNT(*) FROM Trains
UNION ALL
SELECT 'Stations', COUNT(*) FROM Stations
UNION ALL
SELECT 'Routes', COUNT(*) FROM Routes
UNION ALL
SELECT 'Bookings', COUNT(*) FROM Bookings
UNION ALL
SELECT 'Payments', COUNT(*) FROM Payments
UNION ALL
SELECT 'Audit_Logs', COUNT(*) FROM Audit_Logs;


-- =====================================================
-- STEP 61: PROJECT FINAL DOCUMENTATION
-- =====================================================

-- QUESTION 107:
-- Verify Database Objects

USE Railway_Reservation;

-- Verify Tables and Views
SHOW FULL TABLES;

-- Verify All Triggers
SHOW TRIGGERS;

-- Verify Stored Procedures
SHOW PROCEDURE STATUS
WHERE Db = 'Railway_Reservation';
