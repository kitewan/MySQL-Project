-- VALUES

INSERT INTO users (first_name, last_name, email, phone_number, country, gender, registration_date)
VALUES
('Anna', 'Schmidt', 'anna.schmidt@gmail.com', '1511000001', 'Germany', 'Female', '2026-01-05 09:12:00'),
('Liam', 'Johnson', 'liam.johnson@example.com', '7700100002', 'UK', 'Male', '2026-01-12 14:30:00'),
('Sofia', 'Rossi', 'sofia.rossi@gmail.com', '3201000003', 'Italy', 'Female', '2026-01-20 18:45:00'),
('Mohammed', 'Khan', 'mohammed.khan@example.com', '3001000004', 'Pakistan', 'Male', '2026-02-02 11:05:00'),
('Emma', 'Dubois', 'emma.dubois@example.com', '6100000005', 'France', 'Female', '2026-02-14 20:15:00'),
('Lucas', 'Silva', 'lucas.silva@gmail.com', '1191000006', 'Brazil', 'Male', '2026-03-01 08:40:00');

INSERT INTO drivers (first_name, last_name, email, phone_number, gender, driver_status, current_latitude, current_longitude)
VALUES
('David', 'Becker', 'david.becker@example.com', '1522000001', 'Male', 'available', 50.937500, 6.960300),
('Sara', 'Lindholm', 'sara.lindholm@example.com', '7020000002', 'Female', 'on_trip', 50.941300, 6.958300),
('Marco', 'Bianchi', 'marco.bianchi@example.com', '3312000003', 'Male', 'offline', 50.933300, 6.950000),
('Chen', 'Wei', 'chen.wei@example.com', '1382000004', 'Male', 'available', 50.950000, 6.970000);

INSERT INTO vehicle_types (type_name, vehicle_description, base_fare, price_per_km) 
VALUES
('Economy', 'Affordable everyday rides',2.50, 1.20),
('Premium', 'High-end cars with extra comfort', 5.00, 2.50),
('XL', 'Larger cars for groups',4.00, 1.80);

INSERT INTO vehicles (driver_id, vehicle_name, number_plate, vehicle_type_id, is_electric)
VALUES
(1, 'Toyota Prius', 'E-AB 1001', 1, FALSE),-- Economy
(2, 'Tesla Model 3', 'E-CD 1002', 2, TRUE), -- Premium
(3, 'Ford Galaxy', 'E-EF 1003', 3, FALSE); -- XL

INSERT INTO routes (pickup_address, dropoff_address, distance_km)
VALUES
('Central Station', 'City Airport', 12.4),
('Old Town Square', 'Riverside Mall', 4.8),
('University Campus', 'Central Station', 3.2),
('Hotel Panorama', 'Concert Hall', 5.5),
('Greenfield Park', 'Business District', 7.9),
('Harbor Terminal', 'Old Town Square', 9.3),
('Stadium North', 'Central Station', 8.6),
('Tech Park', 'Central Station', 13.0);

INSERT INTO trips (user_id, driver_id, vehicle_id, route_id, trip_status, requested_at, start_time, end_time)
VALUES
(1, 1, 1, 1, 'completed', '2026-09-01 08:00:00', '2026-09-01 08:05:00', '2026-09-01 08:31:00'),
(2, 2, 2, 2, 'completed', '2026-09-02 12:30:00', '2026-09-02 12:34:00', '2026-09-02 12:48:00'),
(3, 3, 3, 3, 'completed', '2026-09-03 17:45:00', '2026-09-03 17:51:00', '2026-09-03 18:01:00'),
(4, 1, 1, 4, 'completed', '2026-09-04 09:10:00', '2026-09-04 09:13:00', '2026-09-04 09:35:00'),
(1, 2, 2, 5, 'completed', '2026-09-05 19:20:00', '2026-09-05 19:24:00', '2026-09-05 19:46:00'),
(5, 1, 1, 6, 'completed', '2026-09-06 10:03:00', '2026-09-06 10:08:00', '2026-09-06 10:33:00'),
(2, 3, 3, 7, 'cancelled', '2026-09-07 14:00:00', NULL, NULL),
(3, 1, 1, 8, 'requested', '2026-12-10 09:10:00', NULL, NULL);

-- amount = base_fare + distance_km * price_per_km of the vehicle type
INSERT INTO payments (trip_id, amount, method, payment_status, paid_at)
VALUES
(1, 17.38, 'card', 'paid', '2026-09-01 08:31:00'),
(2, 17.00, 'wallet', 'paid', '2026-09-02 12:48:00'),
(3, 9.76, 'cash', 'paid', '2026-09-03 18:01:00'),
(4, 9.10, 'card', 'paid', '2026-09-04 09:35:00'),
(5, 24.75, 'card', 'paid', '2026-09-05 19:46:00'),
(6, 13.66, 'wallet', 'paid', '2026-09-06 10:33:00');

INSERT INTO ratings (trip_id, score, user_comment)
VALUES
(1, 5, 'Smooth ride, very friendly driver'),
(2, 4, 'Good, a bit of traffic'),
(3, 3, 'Boring driver' ),
(4, 5, 'Quick and clean car'),
(5, 4, NULL),
(6, 5, 'Great driver');