-- Run this in MySQL Workbench before starting the application
-- (Hibernate will also auto-create/update tables, but this ensures correct structure)

CREATE DATABASE IF NOT EXISTS bloodbank_db;
USE bloodbank_db;

CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS donors (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT,
    blood_group VARCHAR(5),
    contact VARCHAR(20),
    disease VARCHAR(255),
    eligible BOOLEAN DEFAULT TRUE,
    donation_count INT DEFAULT 0,
    last_donation_date DATE,
    next_eligible_date DATE,
    user_id BIGINT,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS patients (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    blood_group VARCHAR(5),
    contact VARCHAR(20),
    address VARCHAR(255),
    user_id BIGINT,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS appointments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    donor_id BIGINT NOT NULL,
    date DATE,
    status VARCHAR(20) DEFAULT 'PENDING',
    admin_note VARCHAR(500),
    FOREIGN KEY (donor_id) REFERENCES donors(id)
);

CREATE TABLE IF NOT EXISTS requests (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    patient_id BIGINT NOT NULL,
    blood_group VARCHAR(5),
    urgency VARCHAR(10),
    status VARCHAR(20) DEFAULT 'PENDING',
    is_emergency BOOLEAN DEFAULT FALSE,
    requested_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(id)
);

CREATE TABLE IF NOT EXISTS blood_stock (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    blood_group VARCHAR(5) NOT NULL UNIQUE,
    units INT DEFAULT 0
);

CREATE TABLE IF NOT EXISTS donation_camps (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    location VARCHAR(255),
    date DATE,
    organizer VARCHAR(100),
    contact_info VARCHAR(100),
    description VARCHAR(500)
);

-- Default blood stock
INSERT IGNORE INTO blood_stock (blood_group, units) VALUES
('A+',0),('A-',0),('B+',0),('B-',0),
('AB+',0),('AB-',0),('O+',0),('O-',0);
