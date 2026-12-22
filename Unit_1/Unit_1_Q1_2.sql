/*
 Name: Shivam Kumar
 Erp id: 11368
 Unit Number: Unit 1
 Question Number: 1.2
 Practical Title: Relational Database Design for a Clinic
*/

-- 1. Entities & Attributes (Clinic Management System)
-- - Patient (patient_id, full_name, gender, dob, phone, address)
-- - Doctor (doctor_id, full_name, specialization, phone)
-- - Appointment (appointment_id, patient_id, doctor_id, appointment_date, status)
-- - Prescription (prescription_id, appointment_id, diagnosis, medicine_details, dosage)
-- - Billing (bill_id, appointment_id, consultation_fee, medicine_cost, total_amount, payment_status)

-- 2. Data Dictionary & Table Creation (PostgreSQL)

CREATE TABLE Patient (
    patient_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10) CHECK (gender IN ('Male', 'Female', 'Other')),
    dob DATE,
    phone VARCHAR(15) UNIQUE NOT NULL,
    address TEXT
);

CREATE TABLE Doctor (
    doctor_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL
);

CREATE TABLE Appointment (
    appointment_id SERIAL PRIMARY KEY,
    patient_id INT NOT NULL REFERENCES Patient(patient_id),
    doctor_id INT NOT NULL REFERENCES Doctor(doctor_id),
    appointment_date TIMESTAMP NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled' CHECK (status IN ('Scheduled', 'Completed', 'Cancelled'))
);

CREATE TABLE Prescription (
    prescription_id SERIAL PRIMARY KEY,
    appointment_id INT NOT NULL UNIQUE REFERENCES Appointment(appointment_id),
    diagnosis TEXT NOT NULL,
    medicine_details TEXT NOT NULL,
    dosage VARCHAR(100)
);

CREATE TABLE Billing (
    bill_id SERIAL PRIMARY KEY,
    appointment_id INT NOT NULL UNIQUE REFERENCES Appointment(appointment_id),
    consultation_fee NUMERIC(10, 2) NOT NULL CHECK (consultation_fee >= 0),
    medicine_cost NUMERIC(10, 2) DEFAULT 0 CHECK (medicine_cost >= 0),
    total_amount NUMERIC(10, 2) GENERATED ALWAYS AS (consultation_fee + medicine_cost) STORED,
    payment_status VARCHAR(20) DEFAULT 'Pending' CHECK (payment_status IN ('Pending', 'Paid'))
);

-- 3. Schema vs Instance Demonstration
-- Schema: Structure defined above (table names, columns, data types, constraints).
-- Instance: Actual data stored in the tables at a particular moment (sample rows below).

INSERT INTO Patient (full_name, gender, dob, phone, address) VALUES
('Rahul Verma', 'Male', '1998-05-12', '9876543210', 'Ranchi'),
('Anita Singh', 'Female', '1995-11-23', '9123456789', 'Patna');

INSERT INTO Doctor (full_name, specialization, phone) VALUES
('Dr. Amit Sharma', 'General Physician', '9988776655'),
('Dr. Neha Gupta', 'Dermatologist', '9911223344');

INSERT INTO Appointment (patient_id, doctor_id, appointment_date, status) VALUES
(1, 1, '2026-12-23 10:30:00', 'Completed'),
(2, 2, '2026-12-24 11:00:00', 'Scheduled');

INSERT INTO Prescription (appointment_id, diagnosis, medicine_details, dosage) VALUES
(1, 'Seasonal Fever', 'Paracetamol 500mg', '1 tablet twice a day after meals');

INSERT INTO Billing (appointment_id, consultation_fee, medicine_cost, payment_status) VALUES
(1, 500.00, 120.00, 'Paid');

-- 4. Why DBMS is Preferable to Independent Files:
-- - Redundancy Control: Patient details are stored once in Patient table instead of repeating in every file.
-- - Consistency: Foreign keys and CHECK constraints ensure valid doctor/patient IDs and accurate billing.
-- - Concurrent Access: Multiple receptionists and doctors can update records safely using transactions.
-- - Recovery: Automated backup and logging protect clinic records from system crashes.
