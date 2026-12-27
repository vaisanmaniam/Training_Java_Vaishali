CREATE DATABASE IF NOT EXISTS day9_insurance; USE day9_insurance;
DROP TABLE IF EXISTS policy_audit; DROP TABLE IF EXISTS claim; DROP TABLE IF EXISTS policy; DROP TABLE IF EXISTS policy_customer;
CREATE TABLE policy_customer(customer_id INT PRIMARY KEY AUTO_INCREMENT,customer_name VARCHAR(100) NOT NULL,email VARCHAR(150) UNIQUE NOT NULL,phone VARCHAR(20));
CREATE TABLE policy(policy_id INT PRIMARY KEY AUTO_INCREMENT,customer_id INT NOT NULL,policy_number VARCHAR(30) UNIQUE NOT NULL,due_date DATE NOT NULL,premium DECIMAL(10,2) NOT NULL,status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',no_claim_years INT NOT NULL DEFAULT 0,FOREIGN KEY(customer_id) REFERENCES policy_customer(customer_id),CHECK(premium>=0));
CREATE TABLE claim(claim_id INT PRIMARY KEY AUTO_INCREMENT,policy_id INT NOT NULL,claim_status VARCHAR(20) NOT NULL,FOREIGN KEY(policy_id) REFERENCES policy(policy_id));
CREATE TABLE policy_audit(audit_id INT PRIMARY KEY AUTO_INCREMENT,policy_id INT NOT NULL,action_name VARCHAR(50) NOT NULL,old_premium DECIMAL(10,2),new_premium DECIMAL(10,2),action_time DATETIME DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(policy_id) REFERENCES policy(policy_id));
INSERT INTO policy_customer(customer_name,email,phone) VALUES('Anu','anu@sample.com','9000000001'),('Bharat','bharat@sample.com','9000000002'),('Chetan','chetan@sample.com','9000000003');
INSERT INTO policy(customer_id,policy_number,due_date,premium,status,no_claim_years) VALUES(1,'POL1001',CURDATE()+INTERVAL 20 DAY,12000,'ACTIVE',3),(2,'POL1002',CURDATE()+INTERVAL 10 DAY,9000,'ACTIVE',1),(3,'POL1003',CURDATE()-INTERVAL 5 DAY,7000,'LAPSED',0);
INSERT INTO claim(policy_id,claim_status) VALUES(1,'CLOSED'),(2,'PENDING');
