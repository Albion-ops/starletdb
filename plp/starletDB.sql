-- =========================================
-- Starlet Technologies Services Management DB
-- =========================================

-- Create Database
CREATE DATABASE starletDB;
USE starletDB;

-- ========================
-- Clients Table
-- ========================
CREATE TABLE Clients (
    clientID INT AUTO_INCREMENT PRIMARY KEY,
    clientName VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address VARCHAR(255)
);

-- ========================
-- Employees Table
-- ========================
CREATE TABLE Employees (
    employeeID INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    role VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- ========================
-- Services Table
-- ========================
CREATE TABLE Services (
    serviceID INT AUTO_INCREMENT PRIMARY KEY,
    serviceName VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

-- ========================
-- Projects Table
-- ========================
CREATE TABLE Projects (
    projectID INT AUTO_INCREMENT PRIMARY KEY,
    clientID INT NOT NULL,
    projectName VARCHAR(100) NOT NULL,
    startDate DATE NOT NULL,
    endDate DATE,
    status ENUM('Planned','In Progress','Completed','On Hold') DEFAULT 'Planned',
    FOREIGN KEY (clientID) REFERENCES Clients(clientID)
);

-- ========================
-- ProjectServices Table (M-to-M between Projects and Services)
-- ========================
CREATE TABLE ProjectServices (
    projectID INT,
    serviceID INT,
    PRIMARY KEY (projectID, serviceID),
    FOREIGN KEY (projectID) REFERENCES Projects(projectID),
    FOREIGN KEY (serviceID) REFERENCES Services(serviceID)
);

-- ========================
-- Assignments Table (M-to-M between Employees and Projects)
-- ========================
CREATE TABLE Assignments (
    employeeID INT,
    projectID INT,
    role VARCHAR(100),
    PRIMARY KEY (employeeID, projectID),
    FOREIGN KEY (employeeID) REFERENCES Employees(employeeID),
    FOREIGN KEY (projectID) REFERENCES Projects(projectID)
);

-- ========================
-- Invoices Table
-- ========================
CREATE TABLE Invoices (
    invoiceID INT AUTO_INCREMENT PRIMARY KEY,
    projectID INT NOT NULL,
    issueDate DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    status ENUM('Pending','Paid','Overdue') DEFAULT 'Pending',
    FOREIGN KEY (projectID) REFERENCES Projects(projectID)
);
