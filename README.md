# Hotel Reservation System (MySQL)

B103 Databases & Big Data – Gisma University of Applied Sciences
Name: _Your Name_ – Student ID: _xxxxxx_
Video: _add link here_

A database for a small hotel. It stores room types, rooms, guests, staff, bookings, payments
and extra services such as breakfast or parking.

## Files

| File | What it does |
|---|---|
| `sql/01_create_tables.sql` | creates the database and the tables |
| `sql/02_procedures_triggers.sql` | 2 triggers and 4 stored procedures |
| `sql/03_insert_data.sql` | sample data |
| `sql/03b_load_csv.sql` | optional: loads 5 more guests from `data/guests_extra.csv` |
| `sql/04_queries.sql` | all the queries |
| `sql/05_tests.sql` | wrong inserts that should give an error (tests the constraints) |
| `erd_workbench.png` | ER diagram |
| `erd_chen.png` | ER diagram in Chen notation |

## How to run

1. Open MySQL Workbench or DBeaver.
2. Run `01`, then `02`, then `03`. The order is important: the triggers must exist before the data is inserted.
3. Run the queries in `04` one by one.
4. Run the tests in `05` one by one. Each one should show an error.

Tested with MySQL 8.0.

## ER diagram

![ER diagram](erd_workbench.png)

Relationships:
- one room type has many rooms
- one guest has many bookings
- one room has many bookings
- one staff member makes many bookings (staff can be empty for online bookings)
- one booking has many payments
- bookings and services are many-to-many, so there is an extra table `Booking_Services`
  (like `Order_Details` in the lecture)

## Normalization

- **1NF:** every column has only one value. For example, each service is its own row in
  `Booking_Services` and not a list like "Breakfast, Spa".
- **2NF:** every table has a primary key with one column, so no column depends on only part of a key.
- **3NF:** the price depends on the room type, not on the room. So the price is stored in
  `Room_Types` and not in `Rooms`. If the price changes, it only has to be changed in one place.

## Constraints

- `PRIMARY KEY` and `AUTO_INCREMENT` in every table
- `FOREIGN KEY` between the tables (a booking needs an existing guest and room)
- `NOT NULL` and `UNIQUE` (for example, the e-mail of a guest must be unique)
- `DEFAULT` (for example, a new booking gets the status 'Confirmed')

## Triggers and procedures

- `log_booking_insert` (AFTER INSERT): saves every new booking in `Booking_Log`
- `log_booking_delete` (AFTER DELETE): saves deleted bookings in `Deleted_Bookings_Log`
- `GetGuestBookings`: shows the bookings of one guest
- `CheckRoomAvailability`: checks if a room is free between two dates
- `MakeBooking`: only saves the booking if the room is free
- `CalculateBookingTotal`: calculates nights × room price + services

## Data

The sample data was made for this project. All people are fictional.
