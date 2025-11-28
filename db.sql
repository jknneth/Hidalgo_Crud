-- ===========================
-- DATABASE INITIALIZATION
-- ===========================
CREATE DATABASE IF NOT EXISTS booking_system;
USE booking_system;

-- ===========================
-- 1. USERS TABLE
-- ===========================
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'customer') DEFAULT 'customer'
);

-- INSERT ADMIN ACCOUNT (placeholder hash)
-- You will update this later using update_admin.php
INSERT INTO users (username, password, role) VALUES
('admin', '$2y$10$placeholderhashplaceholderhashplacehol', 'admin');

-- ===========================
-- 2. SERVICES TABLE
-- ===========================
DROP TABLE IF EXISTS services;

CREATE TABLE services (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

-- SAMPLE SERVICES
INSERT INTO services (name, price) VALUES
('Massage', 999.00),
('Home Service', 1299.00),
('Therapy', 1499.00);

-- ===========================
-- 3. BOOKINGS TABLE
-- ===========================
DROP TABLE IF EXISTS bookings;

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(150) NOT NULL,
    service_id INT NOT NULL,
    booking_date DATE NOT NULL,
    booking_time TIME NOT NULL,

    FOREIGN KEY (service_id) REFERENCES services(id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE
);

CREATE TABLE bookings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  customer_name VARCHAR(150) NOT NULL,
  service_id INT NOT NULL,
  booking_date DATE NOT NULL,
  booking_time TIME NOT NULL,
  FOREIGN KEY (service_id) REFERENCES services(id) ON DELETE CASCADE
);

