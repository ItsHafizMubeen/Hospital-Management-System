-- hospital managemnet system
-- 1. Create and Use Database 
CREATE DATABASE Hospital;
USE Hospital;
-- 2. Create Tables
-- Doctor Table
CREATE TABLE IF NOT EXISTS Doctor (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100) NOT NULL,
    specialty VARCHAR(100) NOT NULL,
    availability VARCHAR(100),
    salary DECIMAL(10, 2)
);

-- Room Table
CREATE TABLE IF NOT EXISTS Room (
    room_number INT PRIMARY KEY,
    room_type VARCHAR(50) NOT NULL,
    charges_per_day DECIMAL(10, 2),
    is_occupied TINYINT(1)
);

-- Patient Table
CREATE TABLE IF NOT EXISTS Patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    gender VARCHAR(10) NOT NULL,
    diagnosis VARCHAR(255),
    admission_date DATE,
    contact_number VARCHAR(15),
    address VARCHAR(255),
    room_number INT,             
    doctor_id INT,
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id),
    FOREIGN KEY (room_number) REFERENCES Room(room_number)
);

-- Appointment Table
CREATE TABLE IF NOT EXISTS Appointment (
    app_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE NOT NULL,
    status VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);
CREATE TABLE IF NOT EXISTS Bills (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    appointment_id INT,
    amount DECIMAL(10, 2),
    billing_date DATE,
    payment_status VARCHAR(20),
    payment_method VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointment(app_id) 
);
DESCRIBE Appointment;

CREATE TABLE IF NOT EXISTS Test_Report (
    report_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    test_type VARCHAR(100),
    test_date DATE,
    result VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);

-- 3. Insert Data

-- Doctor data
INSERT INTO Doctor (doctor_id, doctor_name, specialty, availability, salary) VALUES
(1, 'Doctor_1', 'Pediatrician', 'Tue-Thu-Sat', 120000.00),
(2, 'Doctor_2', 'Orthopedic', 'Mon-Wed-Fri', 150000.00),
(3, 'Doctor_3', 'Pediatrician', 'Mon-Wed-Fri', 125000.00),
(4, 'Doctor_4', 'Neurologist', 'Tue-Thu-Sat', 180000.00),
(5, 'Doctor_5', 'Dermatologist', 'Daily', 140000.00),
(6, 'Doctor_6', 'ENT', 'Mon-Wed-Fri', 130000.00),
(7, 'Doctor_7', 'Orthopedic', 'Tue-Thu-Sat', 150000.00),
(8, 'Doctor_8', 'Cardiologist', 'Mon-Wed-Fri', 190000.00),
(9, 'Doctor_9', 'Dermatologist', 'Daily', 135000.00),
(10, 'Doctor_10', 'Orthopedic', 'Mon-Wed-Fri', 150000.00),
(11, 'Doctor_11', 'Pediatrician', 'Mon-Wed-Fri', 125000.00),
(12, 'Doctor_12', 'Dermatologist', 'Tue-Thu-Sat', 140000.00),
(13, 'Doctor_13', 'Orthopedic', 'Daily', 150000.00),
(14, 'Doctor_14', 'Orthopedic', 'Daily', 155000.00),
(15, 'Doctor_15', 'ENT', 'Daily', 130000.00),
(16, 'Doctor_16', 'Pediatrician', 'Tue-Thu-Sat', 120000.00),
(17, 'Doctor_17', 'Pediatrician', 'Daily', 128000.00),
(18, 'Doctor_18', 'Pediatrician', 'Tue-Thu-Sat', 122000.00),
(19, 'Doctor_19', 'Neurologist', 'Mon-Wed-Fri', 180000.00),
(20, 'Doctor_20', 'Dermatologist', 'Tue-Thu-Sat', 140000.00);

SELECT * FROM Doctor;

-- Room Data
INSERT INTO Room (room_number, room_type, charges_per_day, is_occupied) VALUES
(101, 'ICU', 2000.00, 1),
(102, 'General', 1000.00, 0),
(103, 'Private', 1500.00, 1),
(104, 'Deluxe', 2500.00, 0),
(105, 'Semi-Private', 1200.00, 1);
SELECT * FROM Room;
-- Patient Data (sample of 15 for demo)
INSERT INTO Patient (
    patient_name, age, gender, diagnosis, admission_date,
    contact_number, address, room_number, doctor_id
) VALUES
('Alice Smith', 30, 'Female', 'Flu', '2025-06-01', '1234567890', 'Lahore', 101, 1),
('Bob Johnson', 45, 'Male', 'Fracture', '2025-06-05', '1112223333', 'Karachi', 103, 2),
('Cathy Lee', 28, 'Female', 'Migraine', '2025-06-03', '2223334444', 'Islamabad', 104, 3),
('David Kim', 60, 'Male', 'Diabetes', '2025-06-10', '3334445555', 'Peshawar', 105, 4),
('Emma Watson', 35, 'Female', 'Asthma', '2025-06-02', '4445556666', 'Multan', 102, 5),
('Frank Jones', 50, 'Male', 'Hypertension', '2025-06-11', '5556667777', 'Quetta', 101, 1),
('Grace Hill', 40, 'Female', 'Skin Allergy', '2025-06-04', '6667778888', 'Faisalabad', 103, 2),
('Harry Green', 32, 'Male', 'Fracture', '2025-06-09', '7778889999', 'Hyderabad', 104, 3),
('Ivy Scott', 38, 'Female', 'Bronchitis', '2025-06-06', '8889990000', 'Sialkot', 105, 4),
('Jack Miller', 29, 'Male', 'COVID-19', '2025-06-12', '9990001111', 'Larkana', 102, 5),
('Kylie West', 41, 'Female', 'Hypertension', '2025-06-14', '0001112222', 'Gujranwala', 101, 1),
('Liam Brown', 36, 'Male', 'Back Pain', '2025-06-13', '1112223333', 'Abbottabad', 103, 2),
('Mona King', 27, 'Female', 'Acne', '2025-06-08', '2223334444', 'Bahawalpur', 104, 3),
('Nate Adams', 47, 'Male', 'Stroke', '2025-06-07', '3334445555', 'Rahim Yar Khan', 105, 4),
('Olivia Clark', 33, 'Female', 'Cold', '2025-06-15', '4445556666', 'Sargodha', 102, 5);

SELECT * FROM Patient;
-- Appointment Data
INSERT INTO Appointment (app_id, patient_id, doctor_id, appointment_date, status) VALUES
(1, 1, 14, '2025-07-04', 'Scheduled'),
(2, 2, 9, '2025-07-06', 'Completed'),
(3, 3, 2, '2025-07-11', 'Scheduled'),
(4, 4, 19, '2025-07-08', 'Completed'),
(5, 5, 5, '2025-07-13', 'Completed'),
(6, 6, 14, '2025-07-07', 'Scheduled'),
(7, 7, 5, '2025-07-08', 'Completed'),
(8, 8, 3, '2025-07-21', 'Pending'),
(9, 9, 2, '2025-07-02', 'Scheduled'),
(10, 10, 16, '2025-07-01', 'Completed'),
(11, 7, 1, '2025-07-26', 'Scheduled'),
(12, 12, 4, '2025-07-09', 'Completed'),
(13, 13, 11, '2025-07-09', 'Pending'),
(14, 14, 12, '2025-07-23', 'Scheduled'),
(15, 15, 11, '2025-07-16', 'Completed'),
(16, 14, 6, '2025-07-22', 'Completed'),
(17, 9, 13, '2025-07-05', 'Pending'),
(18, 15, 16, '2025-07-22', 'Pending'),
(19, 10, 6, '2025-07-04', 'Scheduled'),
(20, 11, 7, '2025-07-21', 'Pending');
SELECT * FROM Appointment;
INSERT INTO Bills (patient_id, appointment_id, amount, billing_date, payment_status, payment_method)
VALUES 
(1, 1, 2500.00, '2025-07-01', 'Paid', 'Cash'),
(2, 2, 3200.00, '2025-07-02', 'Unpaid', 'Card'),
(3, 3, 1800.00, '2025-07-03', 'Paid', 'Cash'),
(4, 4, 4500.00, '2025-07-04', 'Pending', 'Insurance'),
(5, 5, 2000.00, '2025-07-05', 'Paid', 'Cash'),
(6, 6, 2800.00, '2025-07-06', 'Paid', 'Card'),
(7, 7, 3000.00, '2025-07-07', 'Unpaid', 'Cash'),
(8, 8, 3500.00, '2025-07-08', 'Paid', 'Card'),
(9, 9, 4000.00, '2025-07-09', 'Paid', 'Insurance'),
(10, 10, 2700.00, '2025-07-10', 'Unpaid', 'Cash'),
(11, 11, 2300.00, '2025-07-11', 'Paid', 'Card'),
(12, 12, 3100.00, '2025-07-12', 'Pending', 'Cash'),
(13, 13, 1900.00, '2025-07-13', 'Paid', 'Cash'),
(14, 14, 2600.00, '2025-07-14', 'Unpaid', 'Card'),
(15, 15, 3300.00, '2025-07-15', 'Paid', 'Insurance');

INSERT INTO Test_Report (report_id, patient_id, doctor_id, test_type, test_date, result) VALUES
(1, 1, 2, 'Blood Test', '2025-07-15', 'Normal'),
(2, 2, 1, 'X-Ray', '2025-07-16', 'Fracture'),
(3, 3, 3, 'MRI', '2025-07-17', 'Normal'),
(4, 4, 4, 'CT Scan', '2025-07-18', 'Mild Abnormality'),
(5, 5, 5, 'Urine Test', '2025-07-19', 'Infection Detected'),
(6, 1, 2, 'ECG', '2025-07-20', 'Irregular'),
(7, 2, 1, 'Blood Sugar', '2025-07-21', 'High'),
(8, 3, 3, 'Thyroid Test', '2025-07-22', 'Low TSH'),
(9, 4, 4, 'CBC', '2025-07-23', 'Normal'),
(10, 5, 5, 'Liver Function', '2025-07-24', 'Elevated Enzymes'),
(11, 1, 2, 'Kidney Function', '2025-07-25', 'Slightly Elevated'),
(12, 2, 1, 'Vitamin D Test', '2025-07-26', 'Deficient'),
(13, 3, 3, 'Eye Test', '2025-07-27', 'Normal'),
(14, 4, 4, 'Hearing Test', '2025-07-28', 'Mild Loss'),
(15, 5, 5, 'COVID-19 PCR', '2025-07-29', 'Negative'),
(16, 1, 2, 'Allergy Test', '2025-07-30', 'Pollen Allergy'),
(17, 2, 1, 'Blood Pressure', '2025-07-31', 'High BP'),
(18, 3, 3, 'Cholesterol Test', '2025-08-01', 'High LDL'),
(19, 4, 4, 'Glucose Tolerance', '2025-08-02', 'Borderline'),
(20, 5, 5, 'Stress Test', '2025-08-03', 'Normal');

-- 4. Queries

-- A. Get all patients with their appointments (INNER JOIN)
SELECT 
    p.patient_name, 
    a.appointment_date, 
    a.status, 
    d.doctor_name
FROM Appointment a
JOIN Patient p ON a.patient_id = p.patient_id
JOIN Doctor d ON a.doctor_id = d.doctor_id;

-- B. Get doctors with their specialties
SELECT doctor_name, specialty FROM Doctor;

-- C. Get all patients and their assigned room info
SELECT 
    p.patient_name, 
    r.room_type, 
    r.charges_per_day, 
    r.is_occupied
FROM Patient p
JOIN Room r ON p.room_number = r.room_number;

-- D. Count of Appointments per Status
SELECT status, COUNT(*) AS total FROM Appointment GROUP BY status;

-- E. Appointments ordered by date (latest first)
SELECT * FROM Appointment ORDER BY appointment_date DESC;

-- F. Number of Patients by Gender
SELECT gender, COUNT(*) AS total FROM Patient GROUP BY gender;

-- G. Find doctors available "Daily"
SELECT doctor_name FROM Doctor WHERE availability = 'Daily';

-- H. FULL OUTER JOIN: Patients and Appointments (MySQL-style)
SELECT p.patient_name, a.appointment_date, a.status
FROM Patient p
LEFT JOIN Appointment a ON p.patient_id = a.patient_id
UNION ALL
SELECT p.patient_name, a.appointment_date, a.status
FROM Appointment a
RIGHT JOIN Patient p ON p.patient_id = a.patient_id
WHERE a.app_id IS NULL;

SELECT Patient.Patient_Name, Appointment.Appointment_Date
FROM Patient
LEFT JOIN Appointment ON Patient.Patient_ID = Appointment.Patient_ID;

SELECT Room.Room_number, Patient.Patient_name
FROM Patient
RIGHT JOIN Room ON Patient.Room_number = Room.Room_number;

SELECT Patient.patient_name, Doctor.doctor_name
FROM Patient
INNER JOIN Doctor ON Patient.doctor_id = Doctor.doctor_id; 

SELECT doctor_id, COUNT(*) AS total_appointments
FROM Appointment
GROUP BY doctor_id;

SELECT doctor_id, COUNT(*) AS total_appointments
FROM Appointment
GROUP BY doctor_id
HAVING COUNT(*) > 5;

SELECT AVG(LENGTH(result)) AS avg_result_length
FROM Test_Report;

SELECT test_type, MAX(test_date) AS latest_test
FROM Test_Report
GROUP BY test_type;

SELECT * FROM Patient
WHERE patient_id IN (
    SELECT DISTINCT patient_id FROM Test_Report
);

SELECT * FROM Doctor
WHERE doctor_id NOT IN (
    SELECT DISTINCT doctor_id FROM Test_Report
);

SELECT * FROM Appointment
WHERE fee > ALL (
    SELECT LENGTH(result) FROM Test_Report
    WHERE result IS NOT NULL
);
CREATE VIEW TestReportDetails AS
SELECT tr.report_id, p.patient_name, d.doctor_name, tr.test_type, tr.result
FROM Test_Report tr
JOIN Patient p ON tr.patient_id = p.patient_id
JOIN Doctor d ON tr.doctor_id = d.doctor_id;


SELECT * FROM TestReportDetails
WHERE test_type = 'Blood Test';

CREATE INDEX idx_patient_id ON Appointment(patient_id);

CREATE INDEX idx_doc_test_date ON Test_Report(doctor_id, test_date);

CREATE TABLE Appointment_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    deleted_id INT,
    deleted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER log_appointment_deletion
BEFORE DELETE ON Appointment
FOR EACH ROW
BEGIN
    INSERT INTO Appointment_Log(deleted_id) VALUES (OLD.appointment_id);
END;
//
DELIMITER ;