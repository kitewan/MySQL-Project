-- --- TRIGGERS --
CREATE TABLE Trip_log (
log_id INT AUTO_INCREMENT PRIMARY KEY,
trip_id INT,
user_id INT,
trip_status VARCHAR(20),
log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
-- Trigger 1: write a log row after every new trip
CREATE TRIGGER log_trip_insert
AFTER INSERT ON Trips
FOR EACH ROW
BEGIN
INSERT INTO Trip_log (trip_id, user_id, trip_status)
VALUES (NEW.trip_id, NEW.user_id, NEW.trip_status);
END //

-- When a trip becomes completed, set the driver back to available
DELIMITER //
CREATE TRIGGER free_driver_after_trip
AFTER UPDATE ON Trips
FOR EACH ROW
BEGIN
IF NEW.trip_status = 'completed' AND OLD.trip_status <> 'completed'
AND NEW.driver_id IS NOT NULL THEN
UPDATE Drivers 
SET driver_status = 'available'
WHERE driver_id = NEW.driver_id;
END IF;
END //

INSERT INTO Routes (pickup_address, dropoff_address, distance_km)
VALUES 
('Lakeview Apartments', 'University Campus', 2.9);

INSERT INTO Trips (user_id, route_id) 
VALUES
(6, 9);
SELECT * FROM Trip_log;

-- Sara (driver 2) finishes the new trip, her status becomes available
UPDATE Trips 
SET driver_id = 2, trip_status = 'completed' 
WHERE trip_id = 9;

SELECT driver_id, first_name, driver_status 
FROM Drivers 
WHERE driver_id = 2;