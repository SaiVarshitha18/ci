CREATE DATABASE IF NOT EXISTS voting_system;
USE voting_system;

-- Users table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin','voter') NOT NULL,
    has_voted BOOLEAN DEFAULT FALSE
);

-- Candidates table
CREATE TABLE candidates (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    party VARCHAR(100),
    votes INT DEFAULT 0
);

-- Sample admin (password is 'admin123' bcrypt hash)
INSERT INTO users (name,email,password,role) VALUES 
('Admin','admin@vote.com','$2b$10$CjwqHT2JtM/ZG8F8Sx2Dwe4zFZJ5U1NljI1cT/aAqIU1Bj9xK9eqK','admin');
