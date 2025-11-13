-- ============================================================
-- DATABASES EXAM: QUESTION 3 SOLUTION (FULLY FIXED VERSION)
-- ============================================================

-- ============================================================
-- 0. SELECT OR CREATE DATABASE
-- ============================================================
CREATE DATABASE IF NOT EXISTS HospitalDB;
USE HospitalDB;

-- ============================================================
-- DROP EXISTING TABLES (so script can be re-run safely)
-- ============================================================
DROP TABLE IF EXISTS Appointments;
DROP TABLE IF EXISTS Patient;
DROP TABLE IF EXISTS Doctor;

-- ============================================================
-- Q3.1 Create Patient table 
-- ============================================================
CREATE TABLE Patient (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    PatientSurname VARCHAR(50),
    DateOfBirth DATE
);

-- ============================================================
-- Q3.2 Create Doctor table 
-- ============================================================
CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(50),
    DoctorSurname VARCHAR(50)
);

-- ============================================================
-- Q3.3 Create Appointments table 
-- ============================================================
CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY,
    AppointmentDate DATE,
    AppointmentTime TIME,
    Duration INT,
    DoctorID INT,
    PatientID INT,
    FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID),
    FOREIGN KEY (PatientID) REFERENCES Patient(PatientID)
);

-- ============================================================
-- Q3.4 Insert data into all tables 
-- ============================================================
INSERT INTO Patient (PatientID, PatientName, PatientSurname, DateOfBirth)
VALUES 
(1, 'Debbie', 'Theart', '1980-03-17'),
(2, 'Thomas', 'Duncan', '1976-08-12');

INSERT INTO Doctor (DoctorID, DoctorName, DoctorSurname)
VALUES
(1, 'Zintle', 'Nukani'),
(2, 'Ravi', 'Maharaj');

INSERT INTO Appointments (AppointmentID, AppointmentDate, AppointmentTime, Duration, DoctorID, PatientID)
VALUES
(1, '2024-01-15', '09:00:00', 15, 2, 1),
(2, '2024-01-18', '15:00:00', 30, 2, 2),
(3, '2024-01-20', '10:00:00', 15, 1, 1),
(4, '2024-01-21', '11:00:00', 15, 2, 1);

-- ============================================================
-- Q3.5 Appointments between 2024-01-16 and 2024-01-20 
-- ============================================================
SELECT * 
FROM Appointments
WHERE AppointmentDate BETWEEN '2024-01-16' AND '2024-01-20';

-- ============================================================
-- Q3.6 Total appointments per patient 
-- ============================================================
SELECT 
    p.PatientName,
    p.PatientSurname,
    COUNT(a.AppointmentID) AS TotalAppointments
FROM Patient p
JOIN Appointments a ON p.PatientID = a.PatientID
GROUP BY p.PatientID
ORDER BY TotalAppointments DESC;

-- ============================================================
-- Q3.7 Display all appointments 
-- ============================================================
SELECT 
    a.AppointmentDate,
    a.AppointmentTime,
    d.DoctorName,
    d.DoctorSurname,
    p.PatientName,
    p.PatientSurname
FROM Appointments a
JOIN Doctor d ON a.DoctorID = d.DoctorID
JOIN Patient p ON a.PatientID = p.PatientID
ORDER BY a.AppointmentDate DESC, a.AppointmentTime;