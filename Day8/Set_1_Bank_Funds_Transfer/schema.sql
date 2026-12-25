CREATE DATABASE IF NOT EXISTS day8_bank_transfer;
USE day8_bank_transfer;

CREATE TABLE accounts (
  account_id INT PRIMARY KEY,
  account_holder VARCHAR(100) NOT NULL,
  balance DECIMAL(12,2) NOT NULL,
  account_status ENUM('ACTIVE','BLOCKED','CLOSED') NOT NULL DEFAULT 'ACTIVE',
  CHECK (balance >= 0)
) ENGINE=InnoDB;

CREATE TABLE bank_transactions (
  transaction_id INT AUTO_INCREMENT PRIMARY KEY,
  from_account INT NOT NULL,
  to_account INT NOT NULL,
  amount DECIMAL(12,2) NOT NULL,
  transaction_fee DECIMAL(8,2) NOT NULL DEFAULT 0,
  transaction_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  transaction_status VARCHAR(20) NOT NULL,
  FOREIGN KEY (from_account) REFERENCES accounts(account_id),
  FOREIGN KEY (to_account) REFERENCES accounts(account_id),
  CHECK (amount > 0),
  CHECK (transaction_fee >= 0),
  CHECK (from_account <> to_account)
) ENGINE=InnoDB;

INSERT INTO accounts(account_id,account_holder,balance,account_status) VALUES
(101,'Arun Kumar',50000,'ACTIVE'),
(102,'Priya S',25000,'ACTIVE'),
(103,'Rahul M',10000,'ACTIVE'),
(104,'Sneha R',40000,'BLOCKED');
