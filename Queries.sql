-- QUERIES
-- ---- Data retrieval (SELECT) ----
USE ride_sharing;
SELECT * FROM Users;
SELECT first_name, last_name FROM Users;
SELECT vehicle_name, number_plate FROM Vehicles;
SELECT trip_id, user_id, trip_status FROM Trips;

-- ---- NULL values ----
SELECT COUNT(*) AS trips_started 
FROM Trips 
WHERE start_time IS NOT NULL;

-- ---- Filtering (WHERE, AND, LIKE, BETWEEN, IN) ----
SELECT * FROM Users 
WHERE country = 'Germany';
SELECT * FROM Payments 
WHERE amount > 15;
SELECT * FROM Payments 
WHERE amount > 15 AND method = 'card';
SELECT * FROM Users 
WHERE email LIKE '%gmail.com';
SELECT * FROM Trips 
WHERE requested_at BETWEEN '2026-09-01' AND '2026-09-04 23:59:59';
SELECT * FROM Payments 
WHERE method IN ('card', 'wallet');

-- Sorting and DISTINCT 
SELECT * FROM Users ORDER BY country ASC;
SELECT * FROM Payments ORDER BY amount DESC;
SELECT DISTINCT trip_status FROM Trips;

-- Aggregate functions
SELECT COUNT(*) AS total_users 
FROM Users;
SELECT SUM(amount) AS total_revenue 
FROM Payments;
SELECT AVG(distance_km) AS average_distance 
FROM Routes;
SELECT MIN(amount) AS cheapest_trip, MAX(amount) AS most_expensive_trip 
FROM Payments;

-- String and date functions
SELECT CONCAT(first_name, ' ', last_name) AS full_name 
FROM Users;
SELECT UPPER(email) AS email_upper 
FROM Users;
SELECT first_name, YEAR(registration_date) AS reg_year, MONTH(registration_date) AS reg_month 
FROM Users;
SELECT first_name, DATEDIFF(CURDATE(), registration_date) AS days_since_registration 
FROM Users;

-- Time taken for each completed trip 
SELECT trip_id, start_time, end_time, duration_minutes
FROM Trips
WHERE trip_status = 'completed';

-- Conditional expressions (IF and CASE)
SELECT first_name, last_name, IF(registration_date > '2026-02-01', 'New', 'Early') AS user_group
FROM Users;

SELECT route_id, pickup_address, dropoff_address, distance_km,
CASE
WHEN distance_km > 10 THEN 'Long'
WHEN distance_km >= 5 THEN 'Medium'
ELSE 'Short'
END AS Trip_length
FROM Routes;

-- GROUP BY and HAVING 
-- Number of users per country
SELECT country, COUNT(*) AS user_count 
FROM Users 
GROUP BY country;

-- Number of trips per status
SELECT trip_status, COUNT(*) AS trip_count 
FROM Trips 
GROUP BY trip_status;

-- Total revenue per payment method
SELECT method, SUM(amount) AS total_amount 
FROM Payments 
GROUP BY method;

-- Average rating per driver, only drivers with an average of 4 or more
SELECT Trips.driver_id, AVG(ratings.score) AS average_score
FROM Ratings
INNER JOIN Trips ON Ratings.trip_id = Trips.trip_id
GROUP BY Trips.driver_id
HAVING AVG(Ratings.score) >= 4;

-- INNER JOIN ----
-- Trips with rider, driver and route
USE ride_sharing;
SELECT trips.trip_id, users.first_name AS rider, drivers.first_name AS driver, routes.pickup_address, routes.dropoff_address
FROM Trips
INNER JOIN Users ON Trips.user_id = Users.user_id
INNER JOIN Drivers ON Trips.driver_id = Drivers.driver_id
INNER JOIN Routes ON Trips.route_id = Routes.route_id;

-- Trips with payment details
SELECT Trips.trip_id, Trips.requested_at, Payments.method, Payments.amount
FROM Trips
INNER JOIN Payments ON Trips.trip_id = Payments.trip_id;

-- Revenue per vehicle type (joins four tables)
SELECT Vehicle_types.type_name, SUM(payments.amount) AS revenue
FROM Payments
INNER JOIN Trips ON Payments.trip_id = Trips.trip_id
INNER JOIN Vehicles ON Trips.vehicle_id = Vehicles.vehicle_id
INNER JOIN Vehicle_types ON Vehicles.vehicle_type_id = Vehicle_types.vehicle_type_id
GROUP BY Vehicle_types.type_name;

-- ---- LEFT JOIN ----
-- Users who have never taken a trip
SELECT Users.user_id, Users.first_name, Users.last_name
FROM Users
LEFT JOIN Trips ON Users.user_id = Trips.user_id
WHERE Trips.trip_id IS NULL;

-- Drivers and their vehicles (drivers without a vehicle show NULL)
SELECT Drivers.driver_id, Drivers.first_name, Vehicles.vehicle_name AS vehicle
FROM Drivers
LEFT JOIN Vehicles ON Drivers.driver_id = Vehicles.driver_id;

-- RIGHT JOIN ----
-- All trips, including those with no payment (cancelled or not yet paid)
SELECT Payments.payment_id, Payments.amount, Trips.trip_id, trips.trip_status
FROM Payments
RIGHT JOIN Trips ON Payments.trip_id = Trips.trip_id;

UPDATE drivers SET driver_status = 'available' WHERE first_name = 'Marco';
