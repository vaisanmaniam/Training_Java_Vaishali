CREATE DATABASE IF NOT EXISTS bank_loan_portfolio; USE bank_loan_portfolio;
CREATE TABLE branches(branch_id INT AUTO_INCREMENT PRIMARY KEY,branch_name VARCHAR(80),city VARCHAR(60));
CREATE TABLE customers(customer_id INT AUTO_INCREMENT PRIMARY KEY,customer_name VARCHAR(80),city VARCHAR(60));
CREATE TABLE employees(employee_id INT AUTO_INCREMENT PRIMARY KEY,employee_name VARCHAR(80));
CREATE TABLE loans(loan_id INT AUTO_INCREMENT PRIMARY KEY,customer_id INT,branch_id INT,employee_id INT,loan_amount DECIMAL(12,2),interest_rate DECIMAL(5,2),loan_date DATE,loan_status VARCHAR(20) DEFAULT 'ACTIVE',FOREIGN KEY(customer_id) REFERENCES customers(customer_id),FOREIGN KEY(branch_id) REFERENCES branches(branch_id),FOREIGN KEY(employee_id) REFERENCES employees(employee_id));
CREATE TABLE repayments(repayment_id INT AUTO_INCREMENT PRIMARY KEY,loan_id INT,repayment_date DATE,amount DECIMAL(12,2),instalment_no INT,FOREIGN KEY(loan_id) REFERENCES loans(loan_id));
CREATE TABLE guarantors(guarantor_id INT AUTO_INCREMENT PRIMARY KEY,loan_id INT,guarantor_customer_id INT,FOREIGN KEY(loan_id) REFERENCES loans(loan_id),FOREIGN KEY(guarantor_customer_id) REFERENCES customers(customer_id));
