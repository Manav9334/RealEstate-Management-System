CREATE DATABASE RealEstateDB;
USE RealEstateDB;

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    role ENUM('Buyer','Seller')
);

CREATE TABLE Agents (
    agent_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    experience_years INT,
    commission_rate DECIMAL(5,2)
);

CREATE TABLE Properties (
    property_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150),
    location VARCHAR(100),
    price DECIMAL(12,2),
    property_type VARCHAR(50),
    seller_id INT,
    agent_id INT,
    status ENUM('Available','Sold') DEFAULT 'Available',
    FOREIGN KEY (seller_id) REFERENCES Users(user_id),
    FOREIGN KEY (agent_id) REFERENCES Agents(agent_id)
);

CREATE TABLE Inquiries (
    inquiry_id INT PRIMARY KEY AUTO_INCREMENT,
    property_id INT,
    buyer_id INT,
    inquiry_date DATE,
    FOREIGN KEY (property_id) REFERENCES Properties(property_id),
    FOREIGN KEY (buyer_id) REFERENCES Users(user_id)
);

CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    property_id INT,
    buyer_id INT,
    transaction_date DATE,
    final_price DECIMAL(12,2),
    FOREIGN KEY (property_id) REFERENCES Properties(property_id),
    FOREIGN KEY (buyer_id) REFERENCES Users(user_id)
);

SHOW DATABASES;