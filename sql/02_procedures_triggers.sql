-- Hotel Reservation System
-- File 02: triggers and stored procedures
-- (run this before file 03 so the triggers work when the data is inserted)

USE hotel_GISMA;

DELIMITER //

-- ===================== TRIGGERS =====================

-- Trigger 1: save every new booking in Booking_Log
CREATE TRIGGER log_booking_insert
AFTER INSERT ON Bookings
FOR EACH ROW
BEGIN
    INSERT INTO Booking_Log (booking_id, guest_id, room_id, check_in_date, check_out_date)
    VALUES (NEW.booking_id, NEW.guest_id, NEW.room_id, NEW.check_in_date, NEW.check_out_date);
END //

-- Trigger 2: save every deleted booking in Deleted_Bookings_Log
CREATE TRIGGER log_booking_delete
AFTER DELETE ON Bookings
FOR EACH ROW
BEGIN
    INSERT INTO Deleted_Bookings_Log (booking_id, guest_id, room_id, check_in_date, check_out_date)
    VALUES (OLD.booking_id, OLD.guest_id, OLD.room_id, OLD.check_in_date, OLD.check_out_date);
END //


-- ===================== STORED PROCEDURES =====================

-- Procedure 1: show all bookings of one guest
CREATE PROCEDURE GetGuestBookings(IN g_id INT)
BEGIN
    SELECT booking_id, room_id, check_in_date, check_out_date, b_status
    FROM Bookings
    WHERE guest_id = g_id;
END //

-- Procedure 2: check if a room is free between two dates
-- (a booking overlaps if it starts before our check-out
--  and ends after our check-in)
CREATE PROCEDURE CheckRoomAvailability(IN r_id INT, IN date_in DATE, IN date_out DATE, OUT room_status VARCHAR(20))
BEGIN
    DECLARE booked INT;

    SELECT COUNT(*) INTO booked
    FROM Bookings
    WHERE room_id = r_id
      AND b_status <> 'Cancelled'
      AND check_in_date < date_out
      AND check_out_date > date_in;

    IF booked = 0 THEN
        SET room_status = 'Available';
    ELSE
        SET room_status = 'Not Available';
    END IF;
END //

-- Procedure 3: make a booking, but only if the room is free
CREATE PROCEDURE MakeBooking(IN g_id INT, IN r_id INT, IN date_in DATE, IN date_out DATE, IN people INT, OUT message VARCHAR(100))
BEGIN
    DECLARE booked INT;

    SELECT COUNT(*) INTO booked
    FROM Bookings
    WHERE room_id = r_id
      AND b_status <> 'Cancelled'
      AND check_in_date < date_out
      AND check_out_date > date_in;

    IF booked = 0 THEN
        INSERT INTO Bookings (booking_date, check_in_date, check_out_date, num_guests, guest_id, room_id)
        VALUES (CURDATE(), date_in, date_out, people, g_id, r_id);
        SET message = 'Booking saved';
    ELSE
        SET message = 'Room is not free on these dates';
    END IF;
END //

-- Procedure 4: calculate the total price of a booking
-- (nights x room price + all services)
CREATE PROCEDURE CalculateBookingTotal(IN b_id INT, OUT total DECIMAL(10, 2))
BEGIN
    DECLARE room_cost DECIMAL(10, 2);
    DECLARE service_cost DECIMAL(10, 2);

    SELECT DATEDIFF(Bookings.check_out_date, Bookings.check_in_date) * Room_Types.price_per_night
    INTO room_cost
    FROM Bookings
    INNER JOIN Rooms ON Bookings.room_id = Rooms.room_id
    INNER JOIN Room_Types ON Rooms.room_type_id = Room_Types.room_type_id
    WHERE Bookings.booking_id = b_id;

    SELECT SUM(quantity * price_each) INTO service_cost
    FROM Booking_Services
    WHERE booking_id = b_id;

    IF service_cost IS NULL THEN
        SET service_cost = 0;
    END IF;

    SET total = room_cost + service_cost;
END //

DELIMITER ;
