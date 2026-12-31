CREATE DATABASE IF NOT EXISTS day10_bank; USE day10_bank;
DROP TABLE IF EXISTS transaction_audit; DROP TABLE IF EXISTS account_transaction; DROP TABLE IF EXISTS accounts;
CREATE TABLE accounts(account_id INT PRIMARY KEY,account_holder VARCHAR(100),account_type VARCHAR(20),balance DECIMAL(12,2) NOT NULL,last_txn_date DATETIME NULL,CHECK(balance>=0 OR account_type<>'SAVINGS'));
CREATE TABLE account_transaction(transaction_id BIGINT AUTO_INCREMENT PRIMARY KEY,account_id INT NOT NULL,txn_type VARCHAR(20),amount DECIMAL(12,2) NOT NULL,txn_time DATETIME DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(account_id) REFERENCES accounts(account_id),CHECK(amount>0));
CREATE TABLE transaction_audit(audit_id BIGINT AUTO_INCREMENT PRIMARY KEY,transaction_id BIGINT,account_id INT,action_type VARCHAR(10),old_amount DECIMAL(12,2),new_amount DECIMAL(12,2),changed_by VARCHAR(288),changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);
INSERT INTO accounts VALUES(1,'Asha','SAVINGS',10000,NULL),(2,'Bala','SAVINGS',8000,NULL),(3,'Charan','SAVINGS',6000,NULL),(4,'Divya','CURRENT',3000,NULL),(5,'Eshan','SAVINGS',9000,NULL);
