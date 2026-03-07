CREATE DATABASE IF NOT EXISTS oceanview;
USE oceanview;

DROP TABLE IF EXISTS bills;
DROP TABLE IF EXISTS reservations;
DROP TABLE IF EXISTS rooms;
DROP TABLE IF EXISTS users;

CREATE TABLE IF NOT EXISTS users (
    userId INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(50) NOT NULL,
    role VARCHAR(20) DEFAULT 'guest',
    phone VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS rooms (
    roomId INT PRIMARY KEY AUTO_INCREMENT,
    roomType VARCHAR(20) NOT NULL,
    price DOUBLE NOT NULL,
    capacity INT DEFAULT 3
);

CREATE TABLE IF NOT EXISTS reservations (
    reservationId INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50),
    guestName VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    roomType VARCHAR(20) NOT NULL,
    checkIn DATE NOT NULL,
    checkOut DATE NOT NULL,
    totalBill DOUBLE NOT NULL
);

CREATE TABLE IF NOT EXISTS bills (
    billId INT PRIMARY KEY AUTO_INCREMENT,
    reservationId INT NOT NULL,
    amount DOUBLE NOT NULL,
    FOREIGN KEY (reservationId) REFERENCES reservations(reservationId) ON DELETE CASCADE
);

-- Insert default user for testing
INSERT INTO users (username, password, role) VALUES ('admin', 'admin123', 'manager');
INSERT INTO users (username, password, role) VALUES ('staff1', 'staffpass', 'staff');
INSERT INTO users (username, password, role) VALUES ('johndoe', 'guest123', 'guest');

-- Insert default rooms
INSERT INTO rooms (roomType, price, capacity) VALUES ('Standard', 100.0, 3);
INSERT INTO rooms (roomType, price, capacity) VALUES ('Deluxe', 150.0, 3);
INSERT INTO rooms (roomType, price, capacity) VALUES ('Suite', 250.0, 3);
