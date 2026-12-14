-- Hotel Reservation System
-- File 04: queries
-- (the sample data is for the date 2026-12-02)

USE hotel_GISMA;
SET sql_safe_updates = 0;


-- ========== 1. SELECT ==========

SELECT * FROM Guests;

SELECT first_name, last_name, country FROM Guests;

SELECT type_name, price_per_night FROM Room_Types;


-- ========== 2. NULL values ==========

-- guests without phone number
SELECT first_name, last_name FROM Guests WHERE phone_number IS NULL;

-- bookings made online (no staff)
SELECT booking_id, guest_id FROM Bookings WHERE staff_id IS NULL;

-- how many guests gave a phone number
SELECT COUNT(*) FROM Guests WHERE phone_number IS NOT NULL;


-- ========== 3. WHERE (filtering) ==========

SELECT * FROM Guests WHERE country = 'Germany';

-- confirmed bookings for more than 2 people
SELECT * FROM Bookings WHERE b_status = 'Confirmed' AND num_guests > 2;

-- family suite or deluxe suite
SELECT * FROM Room_Types WHERE type_name = 'Family Suite' OR type_name = 'Deluxe Suite';

-- all bookings that are not cancelled
SELECT * FROM Bookings WHERE NOT b_status = 'Cancelled';

-- emails that end with .de
SELECT first_name, email FROM Guests WHERE email LIKE '%.de';

-- bookings in summer
SELECT * FROM Bookings WHERE check_in_date BETWEEN '2026-06-01' AND '2026-08-31';

-- guests from some countries
SELECT first_name, last_name, country FROM Guests WHERE country IN ('Germany', 'Austria', 'Netherlands');


-- ========== 4. INSERT, UPDATE, DELETE ==========

-- new guest (no phone number yet)
INSERT INTO Guests (first_name, last_name, email, country, registration_date)
VALUES ('Lena', 'Neumann', 'lena.neumann@mail.de', 'Germany', '2026-12-02');

-- add her phone number
UPDATE Guests SET phone_number = '+49 152 1112233' WHERE email = 'lena.neumann@mail.de';

-- room 205 is repaired
UPDATE Rooms SET r_status = 'Available' WHERE room_number = '205';

-- delete the cancelled bookings that have no payment
-- (the trigger saves them in Deleted_Bookings_Log)
DELETE FROM Bookings WHERE booking_id IN (9, 33);
SELECT * FROM Deleted_Bookings_Log;

-- delete the test guest again
DELETE FROM Guests WHERE email = 'lena.neumann@mail.de';


-- ========== 5. ORDER BY and DISTINCT ==========

SELECT * FROM Guests ORDER BY last_name ASC;

SELECT * FROM Bookings ORDER BY check_in_date DESC;

SELECT * FROM Rooms ORDER BY floor ASC, room_number ASC;

SELECT DISTINCT country FROM Guests;

SELECT DISTINCT payment_method FROM Payments;


-- ========== 6. COUNT, SUM, AVG, MIN, MAX ==========

SELECT COUNT(*) AS total_guests FROM Guests;

SELECT COUNT(DISTINCT country) AS countries FROM Guests;

SELECT SUM(amount) AS total_money FROM Payments WHERE p_status = 'Completed';

SELECT AVG(price_per_night) AS average_price FROM Room_Types;

SELECT MIN(price_per_night) AS cheapest, MAX(price_per_night) AS most_expensive FROM Room_Types;


-- ========== 7. Functions (string, date, numbers) ==========

SELECT CONCAT(first_name, ' ', last_name) AS full_name, UPPER(country), LOWER(email) FROM Guests;

SELECT last_name, LENGTH(last_name), SUBSTRING(last_name, 1, 3) FROM Guests;

SELECT NOW(), CURDATE();

-- number of nights of each booking
SELECT booking_id, DATEDIFF(check_out_date, check_in_date) AS nights FROM Bookings;

SELECT booking_id, YEAR(check_in_date), MONTH(check_in_date), DAY(check_in_date) FROM Bookings;

-- age of the guests
SELECT first_name, FLOOR(DATEDIFF('2026-12-02', date_of_birth) / 365) AS age FROM Guests;

SELECT ROUND(AVG(amount), 2) AS average_payment FROM Payments;


-- ========== 8. IF and CASE ==========

SELECT booking_id, num_guests, IF(num_guests > 2, 'Group', 'Normal') AS booking_type
FROM Bookings;

SELECT type_name, price_per_night,
    CASE
        WHEN price_per_night > 200 THEN 'Expensive'
        WHEN price_per_night >= 100 THEN 'Normal'
        ELSE 'Cheap'
    END AS price_group
FROM Room_Types;


-- ========== 9. GROUP BY and HAVING ==========

-- bookings per status
SELECT b_status, COUNT(*) AS bookings FROM Bookings GROUP BY b_status;

-- guests per country
SELECT country, COUNT(*) AS guests FROM Guests GROUP BY country;

-- money per month
SELECT MONTH(payment_date) AS month, SUM(amount) AS money
FROM Payments
WHERE p_status = 'Completed'
GROUP BY MONTH(payment_date);

-- guests with more than one booking
SELECT guest_id, COUNT(*) AS bookings
FROM Bookings
GROUP BY guest_id
HAVING COUNT(*) > 1;


-- ========== 10. JOINS ==========

-- INNER JOIN: bookings with guest name and room
SELECT Bookings.booking_id, Guests.first_name, Guests.last_name, Rooms.room_number,
       Bookings.check_in_date, Bookings.check_out_date
FROM Bookings
INNER JOIN Guests ON Bookings.guest_id = Guests.guest_id
INNER JOIN Rooms ON Bookings.room_id = Rooms.room_id;

-- INNER JOIN: services in each booking
SELECT Bookings.booking_id, Services.service_name, Booking_Services.quantity, Booking_Services.price_each
FROM Booking_Services
INNER JOIN Bookings ON Booking_Services.booking_id = Bookings.booking_id
INNER JOIN Services ON Booking_Services.service_id = Services.service_id;

-- INNER JOIN + GROUP BY: how much each guest paid
SELECT Guests.first_name, Guests.last_name, SUM(Payments.amount) AS total_paid
FROM Guests
INNER JOIN Bookings ON Guests.guest_id = Bookings.guest_id
INNER JOIN Payments ON Bookings.booking_id = Payments.booking_id
GROUP BY Guests.first_name, Guests.last_name
ORDER BY total_paid DESC;

-- INNER JOIN + GROUP BY: bookings per room type
SELECT Room_Types.type_name, COUNT(*) AS bookings
FROM Bookings
INNER JOIN Rooms ON Bookings.room_id = Rooms.room_id
INNER JOIN Room_Types ON Rooms.room_type_id = Room_Types.room_type_id
GROUP BY Room_Types.type_name;

-- LEFT JOIN: rooms that were never booked
SELECT Rooms.room_number
FROM Rooms
LEFT JOIN Bookings ON Rooms.room_id = Bookings.room_id
WHERE Bookings.booking_id IS NULL;

-- RIGHT JOIN: bookings that have no payment yet
SELECT Bookings.booking_id, Bookings.b_status
FROM Payments
RIGHT JOIN Bookings ON Payments.booking_id = Bookings.booking_id
WHERE Payments.payment_id IS NULL;

-- FULL JOIN (LEFT JOIN + UNION + RIGHT JOIN): all staff and all bookings
SELECT Staff.first_name, Bookings.booking_id
FROM Staff
LEFT JOIN Bookings ON Staff.staff_id = Bookings.staff_id
UNION
SELECT Staff.first_name, Bookings.booking_id
FROM Staff
RIGHT JOIN Bookings ON Staff.staff_id = Bookings.staff_id;


-- ========== 11. LIMIT ==========

-- 5 most recent bookings
SELECT * FROM Bookings ORDER BY check_in_date DESC LIMIT 5;


-- ========== 12. Stored procedures ==========

CALL GetGuestBookings(3);

-- is room 12 free at Christmas?
CALL CheckRoomAvailability(12, '2026-12-24', '2026-12-26', @status);
SELECT @status;

-- this booking works
CALL MakeBooking(2, 3, '2027-03-05', '2027-03-08', 2, @msg);
SELECT @msg;

-- this booking does not work (room 12 is already booked)
CALL MakeBooking(5, 12, '2026-12-24', '2026-12-26', 2, @msg);
SELECT @msg;

-- total price of booking 8
CALL CalculateBookingTotal(8, @total);
SELECT @total;


-- ========== 13. Triggers ==========

-- new bookings are saved by the trigger
SELECT * FROM Booking_Log ORDER BY log_id DESC LIMIT 5;
