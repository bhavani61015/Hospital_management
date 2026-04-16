-- =========================================
-- Hospital Management System SQL Database
-- Designed for Academic Project
-- =========================================

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS hospital_management;
USE hospital_management;

-- =========================================
-- 2. CREATE TABLES
-- =========================================

-- Table 1: Doctors
CREATE TABLE IF NOT EXISTS Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    department VARCHAR(100) NOT NULL,
    role VARCHAR(50) NOT NULL,
    availability VARCHAR(50) DEFAULT 'Available' 
    -- Availability states: 'Available', 'On Duty', 'Off Duty'
);

-- Table 2: Beds
CREATE TABLE IF NOT EXISTS Beds (
    bed_id VARCHAR(20) PRIMARY KEY, -- Utilizing string for custom IDs (e.g., B-101)
    bed_type VARCHAR(50) NOT NULL,
    status VARCHAR(50) DEFAULT 'Available' 
    -- Status states: 'Available', 'Occupied'
);

-- Table 3: Patients
CREATE TABLE IF NOT EXISTS Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    disease VARCHAR(100),
    doctor_id INT,
    bed_id VARCHAR(20),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE SET NULL,
    FOREIGN KEY (bed_id) REFERENCES Beds(bed_id) ON DELETE SET NULL
);

-- =========================================
-- 3. INSERT SAMPLE DATA
-- =========================================

-- Inserting Doctors
INSERT INTO Doctors (doctor_name, department, role, availability) VALUES 
('Dr. Akshya', 'Cardiology', 'Surgeon', 'Available'),
('Dr. Bhavani', 'Neurology', 'Physician', 'On Duty'),
('Dr. Calista Martin', 'Pediatrics', 'Pediatrician', 'Available'),
('Dr. Yuvashree', 'Orthopedics', 'Surgeon', 'Off Duty'),
('Dr. Swarnaja', 'Emergency', 'Chief Medical Officer', 'On Duty');

-- Inserting Beds
INSERT INTO Beds (bed_id, bed_type, status) VALUES 
('B-101', 'General Ward', 'Available'),
('B-102', 'General Ward', 'Occupied'),
('ICU-01', 'ICU', 'Occupied'),
('ICU-02', 'ICU', 'Available'),
('EMR-01', 'Emergency', 'Occupied'),
('MAT-01', 'Maternity', 'Available');

-- Inserting Patients
INSERT INTO Patients (patient_name, age, disease, doctor_id, bed_id) VALUES 
('Alice Smith', 29, 'Appendicitis', 1, 'B-102'),
('Robert Johnson', 54, 'Cardiac Arrest', 1, 'ICU-01'),
('Tommy Boy', 8, 'Severe Asthma', 3, 'EMR-01');


-- =========================================
-- 4. EXAMPLE SELECT QUERIES
-- =========================================

-- View all doctors overview
SELECT * FROM Doctors;

-- View all available beds
SELECT bed_id, bed_type FROM Beds WHERE status = 'Available';

-- View all patients with their assigned doctor and bed details using JOIN
SELECT 
    p.patient_id, 
    p.patient_name, 
    p.disease, 
    d.doctor_name AS assigned_doctor, 
    b.bed_id, 
    b.bed_type 
FROM Patients p
LEFT JOIN Doctors d ON p.doctor_id = d.doctor_id
LEFT JOIN Beds b ON p.bed_id = b.bed_id;


-- =========================================
-- 5. EXAMPLE UPDATE & DELETE QUERIES
-- =========================================

-- Scenario: Patient is discharged. Update bed status to 'Available'.
UPDATE Beds 
SET status = 'Available' 
WHERE bed_id = 'B-102';

-- Remove the patient record after discharge (Optional: often moved to archive instead)
DELETE FROM Patients 
WHERE patient_id = 1;
