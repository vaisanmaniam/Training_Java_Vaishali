CREATE DATABASE IF NOT EXISTS day10_hospital; USE day10_hospital;
DROP TABLE IF EXISTS admission_audit; DROP TABLE IF EXISTS admission; DROP TABLE IF EXISTS ward;
CREATE TABLE ward(ward_id INT PRIMARY KEY,ward_name VARCHAR(100),capacity INT NOT NULL,CHECK(capacity>=0));
CREATE TABLE admission(admission_id INT AUTO_INCREMENT PRIMARY KEY,patient_name VARCHAR(100),ward_id INT NOT NULL,admitted_at DATETIME DEFAULT CURRENT_TIMESTAMP,admission_status VARCHAR(20) DEFAULT 'ADMITTED',FOREIGN KEY(ward_id) REFERENCES ward(ward_id));
CREATE TABLE admission_audit(audit_id BIGINT AUTO_INCREMENT PRIMARY KEY,admission_id INT,action_type VARCHAR(10),old_ward_id INT,new_ward_id INT,old_status VARCHAR(20),new_status VARCHAR(20),changed_by VARCHAR(288),changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO ward VALUES(1,'General',2),(2,'Maternity',3);
INSERT INTO admission(patient_name,ward_id) VALUES('Patient One',1);
