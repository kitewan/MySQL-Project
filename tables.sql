-- RIDE SHARING MANAGEMENT SYSTEM
-- TABLES

DROP DATABASE IF EXISTS ride_sharing;
CREATE SCHEMA ride_sharing;
USE ride_sharing;

-- users
CREATE TABLE Users (
user_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(50)  NOT NULL,
last_name VARCHAR(50)  NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
phone_number VARCHAR(20)  NOT NULL UNIQUE,
country VARCHAR(60),
gender VARCHAR(20),
registration_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Drivers (
driver_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(50)  NOT NULL,
last_name VARCHAR(50)  NOT NULL,
email VARCHAR(100) NOT NULL UNIQUE,
phone_number VARCHAR(20)  NOT NULL UNIQUE,
gender VARCHAR(20),
-- used to track drivers
driver_status ENUM('offline','available','on_trip') NOT NULL DEFAULT 'offline',
current_latitude DECIMAL(9,6),
current_longitude DECIMAL(9,6)
);

-- Vehicle categories 
CREATE TABLE Vehicle_types (
vehicle_type_id INT AUTO_INCREMENT PRIMARY KEY,
type_name VARCHAR(30)  NOT NULL UNIQUE,
vehicle_description VARCHAR(255),
base_fare DECIMAL(6,2) NOT NULL CHECK (base_fare >= 0),
price_per_km DECIMAL(6,2) NOT NULL CHECK (price_per_km >= 0)
);

CREATE TABLE Vehicles (
vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
driver_id INT NOT NULL,
vehicle_name VARCHAR(50) NOT NULL,-- e.g. Toyota Prius
number_plate VARCHAR(20) NOT NULL UNIQUE,
vehicle_type_id INT NOT NULL,
is_electric BOOLEAN NOT NULL DEFAULT FALSE,
FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id),
FOREIGN KEY (vehicle_type_id) REFERENCES Vehicle_types(vehicle_type_id)
);

CREATE TABLE Routes (
route_id INT AUTO_INCREMENT PRIMARY KEY,
pickup_address VARCHAR(255) NOT NULL,
dropoff_address VARCHAR(255) NOT NULL,
distance_km DECIMAL(7,2) CHECK (distance_km >= 0)
);

CREATE TABLE trips (
trip_id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT NOT NULL,
driver_id INT,-- empty until a driver accepts
vehicle_id INT,
route_id INT NOT NULL,
trip_status ENUM('requested','accepted','ongoing','completed','cancelled') NOT NULL DEFAULT 'requested',
requested_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
start_time DATETIME,
end_time DATETIME,
-- time taken
duration_minutes INT GENERATED ALWAYS AS (TIMESTAMPDIFF(MINUTE, start_time, end_time)) STORED,
FOREIGN KEY (user_id) REFERENCES Users(user_id),
FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id),
FOREIGN KEY (vehicle_id) REFERENCES Vehicles(vehicle_id),
FOREIGN KEY (route_id) REFERENCES Routes(route_id)
);

CREATE TABLE Payments (
payment_id INT AUTO_INCREMENT PRIMARY KEY,
trip_id INT NOT NULL UNIQUE,
amount DECIMAL(8,2) NOT NULL CHECK (amount >= 0),
method ENUM('cash','card','wallet') NOT NULL,
payment_status ENUM('pending','paid','failed','refunded') NOT NULL DEFAULT 'pending',
paid_at DATETIME,
FOREIGN KEY (trip_id) REFERENCES Trips(trip_id)
);

-- One rating of the driver per trip
CREATE TABLE Ratings (
rating_id INT AUTO_INCREMENT PRIMARY KEY,
trip_id INT NOT NULL UNIQUE,
score TINYINT NOT NULL CHECK (score BETWEEN 1 AND 5),
user_comment VARCHAR(255),
FOREIGN KEY (trip_id) REFERENCES Trips(trip_id)
);