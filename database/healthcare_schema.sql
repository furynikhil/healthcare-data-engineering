-- ==============================
-- Project: Healthcare Platform
-- Database: healthcare_db
-- Author: Nikhil Chavan
-- Date: 31-12-2025
-- Note: Database Schema and Sample Data
-- ==============================

CREATE DATABASE healthcare_db;

--====== TABLE DEFINITIONS ============
CREATE TABLE patients (
    patient_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender CHAR(1),
    date_of_birth DATE,
    phone VARCHAR(15),
    city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE doctors (
    doctor_id SERIAL PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(50),
    hospital_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hospitals (
    hospital_id SERIAL PRIMARY KEY,
    hospital_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50)
);

CREATE TABLE visits (
    visit_id SERIAL PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    hospital_id INT,
    visit_date DATE,
    visit_type VARCHAR(20), -- OPD / IPD
    diagnosis VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE billing (
    bill_id SERIAL PRIMARY KEY,
    visit_id INT,
    amount NUMERIC(10,2),
    payment_method VARCHAR(20),
    payment_status VARCHAR(20),
    billing_date DATE
);

--==============INSERT SAMPLE DATA==============

INSERT INTO patients 
(first_name, last_name, gender, date_of_birth, phone, city)
VALUES
('Amit', 'Sharma', 'M', '1985-06-12', '9876543210', 'Pune'),
('Sneha', 'Patil', 'F', '1992-03-25', '9876543211', 'Mumbai'),
('Rahul', 'Verma', 'M', '1978-11-02', '9876543212', 'Delhi');

INSERT INTO hospitals (hospital_name, city, state)
VALUES
('City Care Hospital', 'Pune', 'Maharashtra'),
('LifeLine Hospital', 'Mumbai', 'Maharashtra');

INSERT INTO doctors (doctor_name, specialization, hospital_id)
VALUES
('Dr. Mehta', 'Cardiology', 1),
('Dr. Kulkarni', 'Orthopedics', 1),
('Dr. Iyer', 'Neurology', 2);

INSERT INTO visits 
(patient_id, doctor_id, hospital_id, visit_date, visit_type, diagnosis)
VALUES
(1, 1, 1, '2025-01-10', 'OPD', 'Chest Pain'),
(2, 2, 1, '2025-01-11', 'IPD', 'Fracture'),
(3, 3, 2, '2025-01-12', 'OPD', 'Migraine');

INSERT INTO billing
(visit_id, amount, payment_method, payment_status, billing_date)
VALUES
(1, 1500, 'Cash', 'Paid', '2025-01-10'),
(2, 25000, 'Insurance', 'Pending', '2025-01-11'),
(3, 3000, 'UPI', 'Paid', '2025-01-12');

--==========VALIDATE DATA===================

SELECT * FROM patients;
SELECT * FROM doctors;
SELECT * FROM visits;
SELECT * FROM billing;