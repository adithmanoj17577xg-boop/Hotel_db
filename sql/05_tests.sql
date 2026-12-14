-- Hotel Reservation System
-- File 05: tests - all of these should give an ERROR
-- Run them one by one.

USE hotel_GISMA;

-- 1. same primary key twice -> Duplicate entry
INSERT INTO Guests (guest_id, first_name, last_name, email, registration_date)
VALUES (1, 'Test', 'Person', 'test@mail.de', '2026-12-01');

-- 2. email already exists (UNIQUE) -> Duplicate entry
INSERT INTO Guests (first_name, last_name, email, registration_date)
VALUES ('Anna', 'Schmidt', 'anna.schmidt@mail.de', '2026-12-01');

-- 3. last name is missing (NOT NULL) -> Field 'last_name' doesn't have a default value
INSERT INTO Guests (first_name, email, registration_date)
VALUES ('Test', 'test2@mail.de', '2026-12-01');

-- 4. guest 999 does not exist (FOREIGN KEY) -> foreign key constraint fails
INSERT INTO Bookings (booking_date, check_in_date, check_out_date, guest_id, room_id)
VALUES ('2026-12-01', '2027-05-10', '2027-05-12', 999, 3);

-- 5. delete a guest who has bookings (FOREIGN KEY) -> foreign key constraint fails
DELETE FROM Guests WHERE guest_id = 1;
