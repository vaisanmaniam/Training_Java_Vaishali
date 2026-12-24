CREATE DATABASE IF NOT EXISTS insurance_policy_reporting;
USE insurance_policy_reporting;

CREATE TABLE customers (
 customer_id INT AUTO_INCREMENT PRIMARY KEY,
 customer_name VARCHAR(100) NOT NULL,
 date_of_birth DATE NOT NULL,
 city VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE agents (
 agent_id INT AUTO_INCREMENT PRIMARY KEY,
 agent_name VARCHAR(100) NOT NULL,
 branch_city VARCHAR(60) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE products (
 product_id INT AUTO_INCREMENT PRIMARY KEY,
 product_name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE policies (
 policy_id INT AUTO_INCREMENT PRIMARY KEY,
 policy_number VARCHAR(30) NOT NULL UNIQUE,
 customer_id INT NOT NULL,
 product_id INT NOT NULL,
 agent_id INT NOT NULL,
 start_date DATE NOT NULL,
 expiry_date DATE NOT NULL,
 policy_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
 FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
 FOREIGN KEY (product_id) REFERENCES products(product_id),
 FOREIGN KEY (agent_id) REFERENCES agents(agent_id),
 CHECK (expiry_date >= start_date),
 CHECK (policy_status IN ('ACTIVE','EXPIRED','CANCELLED'))
) ENGINE=InnoDB;

CREATE TABLE premiums (
 premium_id INT AUTO_INCREMENT PRIMARY KEY,
 policy_id INT NOT NULL,
 premium_amount DECIMAL(12,2) NOT NULL CHECK (premium_amount >= 0),
 payment_date DATE NOT NULL,
 payment_status VARCHAR(20) NOT NULL DEFAULT 'PAID',
 FOREIGN KEY (policy_id) REFERENCES policies(policy_id),
 CHECK (payment_status IN ('PAID','PENDING','OVERDUE'))
) ENGINE=InnoDB;

CREATE TABLE claims (
 claim_id INT AUTO_INCREMENT PRIMARY KEY,
 policy_id INT NOT NULL,
 claim_date DATE NOT NULL,
 claim_amount DECIMAL(12,2) NOT NULL CHECK (claim_amount >= 0),
 claim_status VARCHAR(20) NOT NULL DEFAULT 'FILED',
 FOREIGN KEY (policy_id) REFERENCES policies(policy_id),
 CHECK (claim_status IN ('FILED','APPROVED','REJECTED','SETTLED'))
) ENGINE=InnoDB;
