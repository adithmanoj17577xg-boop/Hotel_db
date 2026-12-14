-- Hotel Reservation System
-- File 03: insert the sample data
-- (parent tables first, then the tables with foreign keys)

USE hotel_GISMA;

-- Room types (first one as a single insert, the rest as a bulk insert)
INSERT INTO Room_Types (type_name, description, price_per_night, max_occupancy)
VALUES ('Single', 'One single bed, city view', 85.00, 1);

INSERT INTO Room_Types (type_name, description, price_per_night, max_occupancy)
VALUES
('Double', 'One queen-size bed', 120.00, 2),
('Twin', 'Two single beds', 115.00, 2),
('Family Suite', 'Two bedrooms, sofa bed, kitchenette', 210.00, 4),
('Deluxe Suite', 'King-size bed, living area, balcony', 320.00, 3);

-- Rooms (room 205 is under maintenance)
INSERT INTO Rooms (room_number, floor, r_status, room_type_id)
VALUES
('101', 1, 'Available', 1),
('102', 1, 'Available', 1),
('103', 1, 'Available', 2),
('104', 1, 'Available', 2),
('105', 1, 'Available', 3),
('201', 2, 'Available', 2),
('202', 2, 'Available', 2),
('203', 2, 'Available', 3),
('204', 2, 'Available', 4),
('205', 2, 'Maintenance', 1),
('301', 3, 'Available', 4),
('302', 3, 'Available', 5),
('303', 3, 'Available', 2),
('304', 3, 'Available', 3),
('401', 4, 'Available', 5),
('402', 4, 'Available', 4);

-- Guests (not real people, guests 13 and 17 have no phone number)
INSERT INTO Guests (first_name, last_name, email, phone_number, date_of_birth, country, registration_date)
VALUES
('Anna', 'Schmidt', 'anna.schmidt@mail.de', '+49 151 2345678', '1990-04-12', 'Germany', '2025-11-26'),
('Liam', 'O''Connor', 'liam.oconnor@mail.ie', '+353 87 1234567', '1985-09-23', 'Ireland', '2025-11-30'),
('Sofia', 'Rossi', 'sofia.rossi@mail.it', '+39 320 1234567', '1978-01-30', 'Italy', '2025-12-20'),
('James', 'Miller', 'james.miller@mail.com', '+1 212 5550198', '1982-06-15', 'USA', '2025-12-28'),
('Mei', 'Chen', 'mei.chen@mail.cn', '+86 139 12345678', '1995-11-02', 'China', '2026-01-11'),
('Lucas', 'Dubois', 'lucas.dubois@mail.fr', '+33 6 12345678', '1988-03-08', 'France', '2026-02-10'),
('Priya', 'Sharma', 'priya.sharma@mail.in', '+91 98765 43210', '1992-07-19', 'India', '2026-02-25'),
('Jan', 'Kowalski', 'jan.kowalski@mail.pl', '+48 501 234567', '1975-12-01', 'Poland', '2026-03-11'),
('Elena', 'Garcia', 'elena.garcia@mail.es', '+34 612 345678', '1980-05-27', 'Spain', '2026-03-17'),
('Noah', 'Fischer', 'noah.fischer@mail.de', '+49 160 9876543', '1999-02-14', 'Germany', '2026-04-07'),
('Fatima', 'Khan', 'fatima.khan@mail.pk', '+92 300 1234567', '1993-08-05', 'Pakistan', '2026-05-08'),
('Oliver', 'Brown', 'oliver.brown@mail.co.uk', '+44 7700 900123', '1987-10-11', 'United Kingdom', '2026-05-13'),
('Yuki', 'Tanaka', 'yuki.tanaka@mail.jp', NULL, '1991-04-03', 'Japan', '2026-06-02'),
('Emma', 'Jansen', 'emma.jansen@mail.nl', '+31 6 12345678', '1996-09-17', 'Netherlands', '2026-06-12'),
('Ahmed', 'Hassan', 'ahmed.hassan@mail.eg', '+20 100 1234567', '1983-01-22', 'Egypt', '2026-06-19'),
('Isabella', 'Silva', 'isabella.silva@mail.br', '+55 11 912345678', '1994-06-30', 'Brazil', '2026-07-28'),
('Max', 'Weber', 'max.weber@mail.at', NULL, '1979-11-09', 'Austria', '2026-08-30'),
('Olga', 'Ivanova', 'olga.ivanova@mail.ua', '+380 67 1234567', '1986-03-25', 'Ukraine', '2026-10-03'),
('David', 'Cohen', 'david.cohen@mail.com', '+1 415 5550142', '1977-08-14', 'USA', '2026-10-10'),
('Sara', 'Lindqvist', 'sara.lindqvist@mail.se', '+46 70 1234567', '1998-12-20', 'Sweden', '2026-10-11');

-- Staff
INSERT INTO Staff (first_name, last_name, s_role, email, hire_date)
VALUES
('Thomas', 'Becker', 'Manager', 't.becker@hotel-gisma.de', '2019-03-01'),
('Laura', 'Wagner', 'Receptionist', 'l.wagner@hotel-gisma.de', '2021-06-15'),
('Kemal', 'Yilmaz', 'Receptionist', 'k.yilmaz@hotel-gisma.de', '2023-01-10'),
('Nina', 'Hoffmann', 'Concierge', 'n.hoffmann@hotel-gisma.de', '2022-09-01'),
('Paul', 'Richter', 'Housekeeping', 'p.richter@hotel-gisma.de', '2020-04-20'),
('Mia', 'Koch', 'Receptionist', 'm.koch@hotel-gisma.de', '2024-02-05');

-- Services
INSERT INTO Services (service_name, price)
VALUES
('Breakfast', 18.00),
('Airport Transfer', 45.00),
('Spa Treatment', 75.00),
('Late Checkout', 30.00),
('Laundry', 15.00),
('Parking', 20.00);

-- Bookings (staff_id NULL = booked online)
INSERT INTO Bookings (booking_date, check_in_date, check_out_date, num_guests, b_status, guest_id, room_id, staff_id)
VALUES
('2025-12-26', '2026-01-10', '2026-01-14', 2, 'Checked-out', 1, 3, 1),
('2025-12-30', '2026-01-15', '2026-01-17', 1, 'Checked-out', 2, 1, 2),
('2026-01-19', '2026-02-05', '2026-02-10', 4, 'Checked-out', 3, 9, NULL),
('2026-01-27', '2026-02-14', '2026-02-16', 2, 'Checked-out', 4, 12, 1),
('2026-02-10', '2026-03-01', '2026-03-05', 2, 'Checked-out', 5, 6, 3),
('2026-02-28', '2026-03-20', '2026-03-23', 2, 'Checked-out', 1, 3, NULL),
('2026-03-12', '2026-04-02', '2026-04-06', 2, 'Checked-out', 6, 5, 2),
('2026-03-27', '2026-04-18', '2026-04-21', 3, 'Checked-out', 7, 15, 1),
('2026-04-10', '2026-05-03', '2026-05-04', 1, 'Cancelled', 8, 2, NULL),
('2026-04-16', '2026-05-10', '2026-05-15', 4, 'Checked-out', 9, 11, 3),
('2026-05-07', '2026-06-01', '2026-06-07', 2, 'Checked-out', 10, 4, 2),
('2026-05-25', '2026-06-20', '2026-06-27', 4, 'Checked-out', 3, 16, NULL),
('2026-06-07', '2026-07-04', '2026-07-08', 2, 'Checked-out', 11, 7, 1),
('2026-06-12', '2026-07-10', '2026-07-14', 2, 'Checked-out', 12, 13, 2),
('2026-06-16', '2026-07-15', '2026-07-20', 2, 'Checked-out', 4, 12, 1),
('2026-07-02', '2026-08-01', '2026-08-03', 2, 'Checked-out', 13, 8, NULL),
('2026-07-12', '2026-08-12', '2026-08-15', 1, 'Checked-out', 14, 1, 3),
('2026-07-19', '2026-08-20', '2026-08-25', 3, 'Checked-out', 15, 9, 2),
('2026-08-03', '2026-09-05', '2026-09-07', 2, 'Cancelled', 2, 6, NULL),
('2026-08-27', '2026-09-10', '2026-09-13', 2, 'Checked-out', 16, 14, 1),
('2026-09-16', '2026-10-01', '2026-10-04', 2, 'Checked-out', 5, 15, 3),
('2026-09-29', '2026-10-15', '2026-10-19', 2, 'Checked-out', 17, 3, 2),
('2026-10-19', '2026-11-05', '2026-11-08', 2, 'Checked-out', 1, 12, NULL),
('2026-11-02', '2026-11-20', '2026-11-24', 4, 'Checked-out', 18, 11, 1),
('2026-11-09', '2026-11-28', '2026-12-03', 2, 'Checked-in', 19, 4, 2),
('2026-11-10', '2026-11-30', '2026-12-04', 2, 'Checked-in', 7, 15, 1),
('2026-11-10', '2026-12-01', '2026-12-05', 1, 'Checked-in', 20, 2, NULL),
('2026-11-18', '2026-12-10', '2026-12-14', 2, 'Confirmed', 8, 6, 3),
('2026-11-29', '2026-12-22', '2026-12-28', 4, 'Confirmed', 3, 16, NULL),
('2026-11-29', '2026-12-23', '2026-12-27', 2, 'Confirmed', 12, 12, 1),
('2026-11-16', '2026-12-30', '2027-01-02', 2, 'Confirmed', 10, 3, 2),
('2026-11-17', '2026-12-30', '2027-01-03', 4, 'Confirmed', 6, 9, NULL),
('2026-11-27', '2026-12-24', '2026-12-26', 2, 'Cancelled', 14, 7, 2),
('2026-11-19', '2027-01-15', '2027-01-18', 2, 'Confirmed', 4, 15, 1),
('2026-11-20', '2027-02-10', '2027-02-14', 2, 'Confirmed', 11, 13, NULL);

-- Services ordered (price_each is the price of the service at that time)
INSERT INTO Booking_Services (booking_id, service_id, service_date, quantity, price_each)
VALUES
(1, 1, '2026-01-10', 2, 18.00),
(1, 1, '2026-01-11', 2, 18.00),
(1, 1, '2026-01-12', 2, 18.00),
(1, 1, '2026-01-13', 2, 18.00),
(1, 2, '2026-01-10', 1, 45.00),
(3, 1, '2026-02-05', 4, 18.00),
(3, 1, '2026-02-06', 4, 18.00),
(3, 1, '2026-02-07', 4, 18.00),
(3, 1, '2026-02-08', 4, 18.00),
(3, 1, '2026-02-09', 4, 18.00),
(3, 6, '2026-02-05', 1, 20.00),
(3, 6, '2026-02-06', 1, 20.00),
(3, 6, '2026-02-07', 1, 20.00),
(3, 6, '2026-02-08', 1, 20.00),
(3, 6, '2026-02-09', 1, 20.00),
(4, 3, '2026-02-15', 2, 75.00),
(4, 1, '2026-02-14', 2, 18.00),
(4, 1, '2026-02-15', 2, 18.00),
(7, 5, '2026-04-04', 1, 15.00),
(8, 1, '2026-04-18', 3, 18.00),
(8, 1, '2026-04-19', 3, 18.00),
(8, 1, '2026-04-20', 3, 18.00),
(8, 3, '2026-04-19', 3, 75.00),
(8, 2, '2026-04-21', 1, 45.00),
(10, 6, '2026-05-10', 1, 20.00),
(10, 6, '2026-05-11', 1, 20.00),
(10, 6, '2026-05-12', 1, 20.00),
(10, 6, '2026-05-13', 1, 20.00),
(10, 6, '2026-05-14', 1, 20.00),
(11, 4, '2026-06-07', 1, 30.00),
(12, 1, '2026-06-20', 4, 18.00),
(12, 1, '2026-06-21', 4, 18.00),
(12, 1, '2026-06-22', 4, 18.00),
(12, 1, '2026-06-23', 4, 18.00),
(12, 1, '2026-06-24', 4, 18.00),
(12, 1, '2026-06-25', 4, 18.00),
(12, 1, '2026-06-26', 4, 18.00),
(12, 5, '2026-06-24', 2, 15.00),
(15, 3, '2026-07-17', 2, 75.00),
(15, 2, '2026-07-15', 1, 45.00),
(18, 1, '2026-08-20', 3, 18.00),
(18, 1, '2026-08-21', 3, 18.00),
(18, 1, '2026-08-22', 3, 18.00),
(18, 1, '2026-08-23', 3, 18.00),
(18, 1, '2026-08-24', 3, 18.00),
(21, 3, '2026-10-02', 1, 75.00),
(21, 1, '2026-10-01', 2, 18.00),
(21, 1, '2026-10-02', 2, 18.00),
(21, 1, '2026-10-03', 2, 18.00),
(23, 4, '2026-11-08', 1, 30.00),
(24, 6, '2026-11-20', 1, 20.00),
(24, 6, '2026-11-21', 1, 20.00),
(24, 6, '2026-11-22', 1, 20.00),
(24, 6, '2026-11-23', 1, 20.00),
(24, 5, '2026-11-22', 1, 15.00),
(25, 1, '2026-11-29', 2, 18.00),
(25, 1, '2026-11-30', 2, 18.00),
(26, 3, '2026-12-01', 2, 75.00),
(26, 2, '2026-11-30', 1, 45.00),
(27, 5, '2026-12-02', 1, 15.00);

-- Payments
INSERT INTO Payments (payment_date, payment_method, amount, p_status, booking_id)
VALUES
('2026-01-14', 'Credit Card', 669.00, 'Completed', 1),
('2026-01-17', 'PayPal', 170.00, 'Completed', 2),
('2026-02-10', 'Bank Transfer', 1510.00, 'Completed', 3),
('2026-02-16', 'Cash', 862.00, 'Completed', 4),
('2026-02-10', 'Credit Card', 144.00, 'Completed', 5),
('2026-03-05', 'Credit Card', 336.00, 'Completed', 5),
('2026-03-23', 'Credit Card', 360.00, 'Completed', 6),
('2026-04-06', 'Credit Card', 475.00, 'Completed', 7),
('2026-04-21', 'PayPal', 1392.00, 'Completed', 8),
('2026-05-15', 'Cash', 1150.00, 'Completed', 10),
('2026-06-07', 'Credit Card', 750.00, 'Completed', 11),
('2026-06-27', 'Credit Card', 2004.00, 'Completed', 12),
('2026-06-07', 'Credit Card', 144.00, 'Completed', 13),
('2026-07-08', 'Credit Card', 336.00, 'Completed', 13),
('2026-07-14', 'PayPal', 480.00, 'Completed', 14),
('2026-07-20', 'Bank Transfer', 1795.00, 'Completed', 15),
('2026-08-03', 'Cash', 230.00, 'Completed', 16),
('2026-08-15', 'Credit Card', 255.00, 'Completed', 17),
('2026-08-25', 'Credit Card', 1320.00, 'Completed', 18),
('2026-08-03', 'Credit Card', 72.00, 'Refunded', 19),
('2026-08-27', 'PayPal', 103.50, 'Completed', 20),
('2026-09-13', 'Credit Card', 241.50, 'Completed', 20),
('2026-10-04', 'Bank Transfer', 1143.00, 'Completed', 21),
('2026-10-19', 'Cash', 480.00, 'Completed', 22),
('2026-11-08', 'Credit Card', 990.00, 'Completed', 23),
('2026-11-24', 'Credit Card', 785.00, 'Completed', 24),
('2026-11-09', 'Credit Card', 201.60, 'Completed', 25),
('2026-11-10', 'PayPal', 442.50, 'Completed', 26),
('2026-11-10', 'Bank Transfer', 106.50, 'Completed', 27),
('2026-11-18', 'Cash', 144.00, 'Completed', 28),
('2026-11-29', 'Credit Card', 384.00, 'Completed', 30),
('2026-11-16', 'Credit Card', 108.00, 'Pending', 31),
('2026-11-17', 'PayPal', 252.00, 'Completed', 32),
('2026-11-19', 'Cash', 288.00, 'Completed', 34);

-- Check the data
SELECT COUNT(*) AS number_of_bookings FROM Bookings;
SELECT COUNT(*) AS number_of_guests   FROM Guests;
