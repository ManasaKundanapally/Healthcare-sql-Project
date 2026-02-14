CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15)
);
USE healthcare_db;

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15)
);
SELECT * FROM patients;
INSERT INTO patients VALUES
(1, 'Rahul', 30, 'Male', '9876543210'),
(2, 'Anita', 25, 'Female', '9123456780'),
(3, 'Kiran', 40, 'Male', '9988776655');
CREATE TABLE doctors (
    doctor_id INT PRIMARY KEY,
    name VARCHAR(50),
    specialization VARCHAR(50)
);
INSERT INTO doctors VALUES
(101, 'Dr. Sharma', 'Cardiology'),
(102, 'Dr. Mehta', 'Dermatology'),
(103, 'Dr. Rao', 'Orthopedics');
SELECT * FROM doctors;
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    diagnosis VARCHAR(100),

    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);
INSERT INTO appointments VALUES
(1, 1, 101, '2026-02-10', 'Heart Checkup'),
(2, 2, 102, '2026-02-11', 'Skin Allergy'),
(3, 3, 103, '2026-02-12', 'Knee Pain');
SELECT * FROM appointments;
CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY,
    appointment_id INT,
    treatment_details VARCHAR(100),
    cost DECIMAL(10,2),

    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
CREATE TABLE treatments (
    treatment_id INT PRIMARY KEY,
    appointment_id INT,
    treatment_details VARCHAR(100),
    cost DECIMAL(10,2),

    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
INSERT INTO treatments VALUES
(1, 1, 'ECG Test', 1500),
(2, 2, 'Allergy Medication', 800),
(3, 3, 'X-Ray', 1200);
SELECT * FROM treatments;
CREATE TABLE billing (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20),

    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);
INSERT INTO billing VALUES
(1, 1, 1500, 'Paid'),
(2, 2, 800, 'Pending'),
(3, 3, 1200, 'Paid');
SELECT * FROM billing;
SELECT 
    p.name AS patient,
    d.name AS doctor,
    a.appointment_date,
    a.diagnosis
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id;
SELECT SUM(cost) AS total_revenue
FROM treatments;
SELECT 
    d.name AS doctor,
    COUNT(a.appointment_id) AS total_appointments
FROM doctors d
LEFT JOIN appointments a 
    ON d.doctor_id = a.doctor_id
GROUP BY d.name;
SELECT 
    treatment_details,
    MAX(cost) AS highest_cost
FROM treatments;
SELECT 
    treatment_details,
    cost
FROM treatments
ORDER BY cost DESC
LIMIT 1;
SELECT 
    p.name AS patient,
    b.total_amount
FROM patients p
JOIN billing b 
    ON p.patient_id = b.patient_id
WHERE b.payment_status = 'Pending';
SELECT 
    d.name AS doctor,
    SUM(t.cost) AS revenue_generated
FROM doctors d
JOIN appointments a 
    ON d.doctor_id = a.doctor_id
JOIN treatments t 
    ON a.appointment_id = t.appointment_id
GROUP BY d.name;
