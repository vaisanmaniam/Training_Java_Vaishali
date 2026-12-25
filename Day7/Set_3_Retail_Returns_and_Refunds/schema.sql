CREATE DATABASE IF NOT EXISTS retail_returns_refunds; USE retail_returns_refunds;
CREATE TABLE regions(region_id INT AUTO_INCREMENT PRIMARY KEY,region_name VARCHAR(60) UNIQUE);
CREATE TABLE stores(store_id INT AUTO_INCREMENT PRIMARY KEY,store_name VARCHAR(80),region_id INT,FOREIGN KEY(region_id) REFERENCES regions(region_id));
CREATE TABLE customers(customer_id INT AUTO_INCREMENT PRIMARY KEY,customer_name VARCHAR(80));
CREATE TABLE products(product_id INT AUTO_INCREMENT PRIMARY KEY,product_name VARCHAR(80),category VARCHAR(60));
CREATE TABLE employees(employee_id INT AUTO_INCREMENT PRIMARY KEY,employee_name VARCHAR(80),manager_id INT NULL,store_id INT,FOREIGN KEY(manager_id) REFERENCES employees(employee_id),FOREIGN KEY(store_id) REFERENCES stores(store_id));
CREATE TABLE sales(sale_id INT AUTO_INCREMENT PRIMARY KEY,customer_id INT,product_id INT,store_id INT,employee_id INT,sale_date DATE,quantity INT,sale_amount DECIMAL(10,2),FOREIGN KEY(customer_id) REFERENCES customers(customer_id),FOREIGN KEY(product_id) REFERENCES products(product_id),FOREIGN KEY(store_id) REFERENCES stores(store_id),FOREIGN KEY(employee_id) REFERENCES employees(employee_id));
CREATE TABLE returns(return_id INT AUTO_INCREMENT PRIMARY KEY,sale_id INT,return_date DATE,return_quantity INT,return_reason VARCHAR(200),FOREIGN KEY(sale_id) REFERENCES sales(sale_id));
CREATE TABLE refunds(refund_id INT AUTO_INCREMENT PRIMARY KEY,return_id INT,refund_date DATE,refund_amount DECIMAL(10,2),FOREIGN KEY(return_id) REFERENCES returns(return_id));
