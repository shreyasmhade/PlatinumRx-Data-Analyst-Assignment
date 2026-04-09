-- ============================================================
-- PlatinumRx Assignment | Hotel Management System
-- File: 01_Hotel_Schema_Setup.sql
-- Description: Table creation + sample data insertion
-- ============================================================

-- Drop tables if they already exist (for re-runs)
DROP TABLE IF EXISTS booking_commercials;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS rooms;
DROP TABLE IF EXISTS users;

-- ------------------------------------------------------------
-- Table: users
-- ------------------------------------------------------------
CREATE TABLE users (
    user_id     INT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    email       VARCHAR(150),
    phone       VARCHAR(20),
    created_at  DATE
);

-- ------------------------------------------------------------
-- Table: rooms
-- ------------------------------------------------------------
CREATE TABLE rooms (
    room_id     INT PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL,
    room_type   VARCHAR(50),   -- e.g. Deluxe, Suite, Standard
    floor       INT,
    status      VARCHAR(20)    -- Available / Occupied / Maintenance
);

-- ------------------------------------------------------------
-- Table: items
-- ------------------------------------------------------------
CREATE TABLE items (
    item_id     INT PRIMARY KEY,
    item_name   VARCHAR(100) NOT NULL,
    category    VARCHAR(50),   -- e.g. Food, Beverage, Service
    rate        DECIMAL(10,2)
);

-- ------------------------------------------------------------
-- Table: bookings
-- ------------------------------------------------------------
CREATE TABLE bookings (
    booking_id      INT PRIMARY KEY,
    user_id         INT NOT NULL,
    room_id         INT NOT NULL,
    check_in_date   DATE NOT NULL,
    check_out_date  DATE,
    booking_date    DATE NOT NULL,
    status          VARCHAR(20),   -- Confirmed / Cancelled / Completed
    FOREIGN KEY (user_id)  REFERENCES users(user_id),
    FOREIGN KEY (room_id)  REFERENCES rooms(room_id)
);

-- ------------------------------------------------------------
-- Table: booking_commercials  (line items / charges per booking)
-- ------------------------------------------------------------
CREATE TABLE booking_commercials (
    commercial_id   INT PRIMARY KEY,
    booking_id      INT NOT NULL,
    item_id         INT NOT NULL,
    quantity        INT NOT NULL DEFAULT 1,
    rate            DECIMAL(10,2) NOT NULL,   -- rate at time of order
    order_date      DATE NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id)    REFERENCES items(item_id)
);

-- ============================================================
-- SAMPLE DATA
-- ============================================================

INSERT INTO users (user_id, name, email, phone, created_at) VALUES
(1, 'Alice Johnson',  'alice@email.com',  '9000000001', '2021-01-10'),
(2, 'Bob Smith',      'bob@email.com',    '9000000002', '2021-03-15'),
(3, 'Carol White',    'carol@email.com',  '9000000003', '2021-05-20'),
(4, 'David Brown',    'david@email.com',  '9000000004', '2021-07-11'),
(5, 'Eva Green',      'eva@email.com',    '9000000005', '2021-09-01');

INSERT INTO rooms (room_id, room_number, room_type, floor, status) VALUES
(1, '101', 'Standard', 1, 'Available'),
(2, '202', 'Deluxe',   2, 'Available'),
(3, '303', 'Suite',    3, 'Available'),
(4, '104', 'Standard', 1, 'Available'),
(5, '205', 'Deluxe',   2, 'Occupied');

INSERT INTO items (item_id, item_name, category, rate) VALUES
(1, 'Room Rent',       'Service',   2000.00),
(2, 'Breakfast',       'Food',       350.00),
(3, 'Lunch',           'Food',       500.00),
(4, 'Dinner',          'Food',       600.00),
(5, 'Mineral Water',   'Beverage',    50.00),
(6, 'Laundry',         'Service',   200.00),
(7, 'Spa',             'Service',  1500.00),
(8, 'Airport Pickup',  'Service',   800.00);

INSERT INTO bookings (booking_id, user_id, room_id, check_in_date, check_out_date, booking_date, status) VALUES
(1001, 1, 1, '2021-10-05', '2021-10-08', '2021-10-01', 'Completed'),
(1002, 2, 2, '2021-10-15', '2021-10-18', '2021-10-10', 'Completed'),
(1003, 3, 3, '2021-11-01', '2021-11-05', '2021-10-25', 'Completed'),
(1004, 4, 4, '2021-11-10', '2021-11-12', '2021-11-05', 'Completed'),
(1005, 5, 5, '2021-11-20', '2021-11-25', '2021-11-15', 'Completed'),
(1006, 1, 2, '2021-11-28', '2021-12-02', '2021-11-22', 'Completed'),
(1007, 2, 3, '2021-12-05', '2021-12-10', '2021-12-01', 'Completed'),
(1008, 3, 1, '2022-01-03', '2022-01-06', '2021-12-28', 'Confirmed'),
(1009, 4, 5, '2022-01-15', '2022-01-18', '2022-01-10', 'Confirmed'),
(1010, 5, 2, '2022-02-01', '2022-02-04', '2022-01-25', 'Confirmed');

INSERT INTO booking_commercials (commercial_id, booking_id, item_id, quantity, rate, order_date) VALUES
-- Booking 1001 (Oct)
(1, 1001, 1, 3, 2000.00, '2021-10-05'),
(2, 1001, 2, 3,  350.00, '2021-10-05'),
(3, 1001, 5, 5,   50.00, '2021-10-06'),
-- Booking 1002 (Oct)
(4, 1002, 1, 3, 2000.00, '2021-10-15'),
(5, 1002, 3, 2,  500.00, '2021-10-16'),
(6, 1002, 4, 2,  600.00, '2021-10-16'),
(7, 1002, 7, 1, 1500.00, '2021-10-17'),
-- Booking 1003 (Nov)
(8,  1003, 1, 4, 2000.00, '2021-11-01'),
(9,  1003, 2, 4,  350.00, '2021-11-01'),
(10, 1003, 4, 4,  600.00, '2021-11-02'),
(11, 1003, 6, 2,  200.00, '2021-11-03'),
-- Booking 1004 (Nov)
(12, 1004, 1, 2, 2000.00, '2021-11-10'),
(13, 1004, 3, 2,  500.00, '2021-11-11'),
(14, 1004, 8, 1,  800.00, '2021-11-10'),
-- Booking 1005 (Nov)
(15, 1005, 1, 5, 2000.00, '2021-11-20'),
(16, 1005, 2, 5,  350.00, '2021-11-20'),
(17, 1005, 3, 3,  500.00, '2021-11-21'),
(18, 1005, 7, 2, 1500.00, '2021-11-22'),
-- Booking 1006 (Nov-Dec)
(19, 1006, 1, 4, 2000.00, '2021-11-28'),
(20, 1006, 4, 3,  600.00, '2021-11-29'),
(21, 1006, 5, 10,  50.00, '2021-11-30'),
-- Booking 1007 (Dec)
(22, 1007, 1, 5, 2000.00, '2021-12-05'),
(23, 1007, 2, 5,  350.00, '2021-12-05'),
(24, 1007, 7, 3, 1500.00, '2021-12-07'),
(25, 1007, 8, 1,  800.00, '2021-12-05');
