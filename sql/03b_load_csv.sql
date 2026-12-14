-- Hotel Reservation System
-- File 03b (optional): load 5 more guests from a CSV file
-- Change /PATH/ to the folder where the csv file is on your computer.
-- If you get the "local file" error: add OPT_LOCAL_INFILE=1 in the connection settings
-- (Edit Connection -> Advanced) and run SET GLOBAL local_infile = 1;
-- \N in the csv file means NULL.

USE hotel_GISMA;

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE '/PATH/hotel-db/data/guests_extra.csv'
INTO TABLE Guests
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(first_name, last_name, email, phone_number, date_of_birth, country, registration_date);

SELECT * FROM Guests WHERE guest_id > 20;
