-- --- STORED PROCEDURE --
DELIMITER //
-- Show all trips of one user
CREATE PROCEDURE GetUserTrips(IN u_id INT)
BEGIN
SELECT trips.trip_id, trips.requested_at, routes.pickup_address, routes.dropoff_address, trips.trip_status
FROM Trips
INNER JOIN Routes ON Trips.route_id = Routes.route_id
WHERE Trips.user_id = u_id;
END //

-- Calculate the fare of a trip: base_fare + distance_km * price_per_km
DELIMITER //
CREATE PROCEDURE CalculateFare(IN t_id INT, OUT fare DECIMAL(10, 2))
BEGIN
SELECT Vehicle_types.base_fare + Routes.distance_km * Vehicle_types.price_per_km INTO fare
FROM Trips
INNER JOIN Routes ON Trips.route_id = Routes.route_id
INNER JOIN Vehicles ON Trips.vehicle_id = Vehicles.vehicle_id
INNER JOIN Vehicle_types ON Vehicles.vehicle_type_id = Vehicle_types.vehicle_type_id
WHERE Trips.trip_id = t_id;
END //

DELIMITER ;

-- Try them
CALL GetUserTrips(1);
CALL CalculateFare(1, @fare);
SELECT @fare AS fare_for_trip_1;
