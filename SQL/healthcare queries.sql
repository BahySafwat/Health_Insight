USE master;
GO

IF DB_ID('HealthcareDB') IS NOT NULL
BEGIN
    ALTER DATABASE HealthcareDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE HealthcareDB;
END
GO

CREATE DATABASE HealthcareDB;
GO

USE HealthcareDB;
GO

-- 1. Create Tables
CREATE TABLE doctors (
    doctor VARCHAR(100) NOT NULL PRIMARY KEY,
    specialty VARCHAR(50) NOT NULL,
    department VARCHAR(50) NOT NULL,
    years_of_experience INT NOT NULL
);

CREATE TABLE hospitals (
    hospital VARCHAR(100) NOT NULL PRIMARY KEY,
    city VARCHAR(50) NOT NULL,
    state CHAR(2) NOT NULL,
    facility_type VARCHAR(50) NOT NULL,
    total_beds INT NOT NULL
);

CREATE TABLE patients (
    patient_name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    gender VARCHAR(20) NOT NULL,
    blood_type VARCHAR(5) NOT NULL,
    medical_condition VARCHAR(50) NOT NULL,
    date_of_admission VARCHAR(50) NOT NULL,
    doctor VARCHAR(100) NOT NULL,
    hospital VARCHAR(100) NOT NULL,
    insurance_provider VARCHAR(50) NOT NULL,
    billing_amount DECIMAL(18, 6) NOT NULL,
    room_number INT NOT NULL,
    admission_type VARCHAR(30) NOT NULL,
    discharge_date VARCHAR(50) NOT NULL,
    medication VARCHAR(50) NOT NULL,
    test_results VARCHAR(30) NOT NULL,
    days_spent_in_hospital INT NOT NULL,
    category_time_spent VARCHAR(30) NOT NULL,
    age_category VARCHAR(30) NOT NULL,
    billing_tier NVARCHAR(30) NOT NULL,
    patient_total_visits INT NOT NULL,
    patient_type VARCHAR(30) NOT NULL,
    stay_type VARCHAR(30) NOT NULL,
    CONSTRAINT FK_patients_doctors FOREIGN KEY (doctor) REFERENCES doctors(doctor),
    CONSTRAINT FK_patients_hospitals FOREIGN KEY (hospital) REFERENCES hospitals(hospital)
);
GO

-- 2. Load Data from CSVs
BULK INSERT doctors
FROM 'C:\Users\Bahy\Desktop\Bahy_DEPI-Project\DATA\CSV\Doctors_Directory.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2);

BULK INSERT hospitals
FROM 'C:\Users\Bahy\Desktop\Bahy_DEPI-Project\DATA\CSV\Hospitals_Directory.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2);

BULK INSERT patients
FROM 'C:\Users\Bahy\Desktop\Bahy_DEPI-Project\DATA\CSV\patients.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2);
GO

-- 3. Healthcare Project Q&A Queries

-- how many patients for each condition
SELECT medical_condition, COUNT(*) AS patients
FROM patients
GROUP BY medical_condition
ORDER BY patients DESC;

-- avg bill for each condition
SELECT medical_condition, AVG(billing_amount) AS avg_bill
FROM patients
GROUP BY medical_condition
ORDER BY avg_bill DESC;

-- avg days in hospital by admission type
SELECT admission_type, AVG(days_spent_in_hospital) AS avg_days
FROM patients
GROUP BY admission_type;

-- total billing by insurance company
SELECT insurance_provider, SUM(billing_amount) AS total_bill
FROM patients
GROUP BY insurance_provider
ORDER BY total_bill DESC;

-- patients by age group
SELECT age_category, COUNT(*) AS patients
FROM patients
GROUP BY age_category;

-- repeat vs single visit
SELECT patient_type, COUNT(*) AS patients, AVG(billing_amount) AS avg_bill
FROM patients
GROUP BY patient_type;

-- top 10 hospitals with city
SELECT TOP 10 p.hospital, h.city, COUNT(*) AS patients
FROM patients p
JOIN hospitals h ON p.hospital = h.hospital
GROUP BY p.hospital, h.city
ORDER BY patients DESC;

-- patients by city
SELECT h.city, COUNT(*) AS patients
FROM patients p
JOIN hospitals h ON p.hospital = h.hospital
GROUP BY h.city
ORDER BY patients DESC;

-- patients by doctor specialty
SELECT d.specialty, COUNT(*) AS patients
FROM patients p
JOIN doctors d ON p.doctor = d.doctor
GROUP BY d.specialty
ORDER BY patients DESC;

-- test results for each condition
SELECT medical_condition, test_results, COUNT(*) AS patients
FROM patients
GROUP BY medical_condition, test_results
ORDER BY medical_condition;