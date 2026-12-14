-- Hotel Reservation System
-- File 01: create the database and the tables

-- (to start again from zero, first run: DROP SCHEMA hotel_GISMA;)
CREATE SCHEMA hotel_GISMA;
USE hotel_GISMA;

SET sql_safe_updates = 0;


-- Room types (price and number of people depend on the type of room)
CREATE TABLE Room_Types (
    room_type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255),
    price_per_night DECIMAL(10, 2) NOT NULL,
    max_occupancy INT NOT NULL
);

-- Rooms of the hotel (one room type has many rooms)
CREATE TABLE Rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL UNIQUE,
    floor INT NOT NULL,
    r_status VARCHAR(20) DEFAULT 'Available',
    room_type_id INT NOT NULL,
    FOREIGN KEY (room_type_id) REFERENCES Room_Types(room_type_id)
);

-- Guests
CREATE TABLE Guests (
    guest_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    date_of_birth DATE,
    country VARCHAR(50),
    registration_date DATE NOT NULL
);

-- Staff who make bookings at the front desk
CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    s_role VARCHAR(30) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL
);

-- Bookings (a guest books one room for some nights)
-- staff_id can be NULL when the guest booked online
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_date DATE NOT NULL,
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,
    num_guests INT NOT NULL DEFAULT 1,
    b_status VARCHAR(20) DEFAULT 'Confirmed',
    guest_id INT NOT NULL,
    room_id INT NOT NULL,
    staff_id INT,
    FOREIGN KEY (guest_id) REFERENCES Guests(guest_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id)
);

-- Payments (one booking can have many payments, e.g. deposit + rest)
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(50),
    amount DECIMAL(10, 2) NOT NULL,
    p_status VARCHAR(20) DEFAULT 'Completed',
    booking_id INT NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);

-- Extra services (breakfast, spa, parking ...)
CREATE TABLE Services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(50) NOT NULL UNIQUE,
    price DECIMAL(10, 2) NOT NULL
);

-- Services ordered in a booking
-- (bookings and services are many-to-many, so we need this extra table,
--  like Order_Details in the lecture)
CREATE TABLE Booking_Services (
    booking_service_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    service_id INT NOT NULL,
    service_date DATE NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    price_each DECIMAL(10, 2),
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);

-- Log tables for the triggers (like Order_Log in the lecture)
CREATE TABLE Booking_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT,
    guest_id INT,
    room_id INT,
    check_in_date DATE,
    check_out_date DATE,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Deleted_Bookings_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT,
    guest_id INT,
    room_id INT,
    check_in_date DATE,
    check_out_date DATE,
    deleted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SHOW TABLES;
