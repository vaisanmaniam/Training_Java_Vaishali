CREATE DATABASE hospital_patient_records;
USE hospital_patient_records;

CREATE TABLE Department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
        REFERENCES Department(department_id)
) ENGINE=InnoDB;

CREATE TABLE Visit (
    visit_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(255) NOT NULL,
    prescription VARCHAR(255),
    status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
) ENGINE=InnoDB;
CREATE TABLE Billing (
    billing_id INT AUTO_INCREMENT PRIMARY KEY,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10,2) NOT NULL CHECK (bill_amount >= 0),
    FOREIGN KEY (visit_id) REFERENCES Visit(visit_id)
) ENGINE=InnoDB;