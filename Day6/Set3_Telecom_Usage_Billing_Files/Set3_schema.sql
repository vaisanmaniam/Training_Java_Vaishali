CREATE DATABASE IF NOT EXISTS telecom_usage_billing;
USE telecom_usage_billing;

CREATE TABLE plans (
    plan_id INT AUTO_INCREMENT PRIMARY KEY,
    plan_name VARCHAR(100) NOT NULL UNIQUE,
    monthly_fee DECIMAL(10,2) NOT NULL,
    data_limit_gb DECIMAL(10,2) NOT NULL,
    CHECK (monthly_fee >= 0),
    CHECK (data_limit_gb >= 0)
) ENGINE=InnoDB;

CREATE TABLE subscribers (
    subscriber_id INT AUTO_INCREMENT PRIMARY KEY,
    subscriber_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20) NOT NULL UNIQUE,
    circle VARCHAR(60) NOT NULL,
    plan_id INT NOT NULL,
    activation_date DATE NOT NULL,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
) ENGINE=InnoDB;

CREATE TABLE call_records (
    call_id INT AUTO_INCREMENT PRIMARY KEY,
    subscriber_id INT NOT NULL,
    call_date DATE NOT NULL,
    call_minutes DECIMAL(8,2) NOT NULL,
    data_used_gb DECIMAL(10,2) DEFAULT NULL,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id),
    CHECK (call_minutes >= 0),
    CHECK (data_used_gb IS NULL OR data_used_gb >= 0)
) ENGINE=InnoDB;

CREATE TABLE invoices (
    invoice_id INT AUTO_INCREMENT PRIMARY KEY,
    invoice_number VARCHAR(30) NOT NULL UNIQUE,
    subscriber_id INT NOT NULL,
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    invoice_amount DECIMAL(10,2) NOT NULL,
    paid_date DATE DEFAULT NULL,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id),
    CHECK (invoice_amount >= 0),
    CHECK (due_date >= invoice_date)
) ENGINE=InnoDB;
