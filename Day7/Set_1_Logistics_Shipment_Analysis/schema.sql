CREATE DATABASE IF NOT EXISTS logistics_shipment_analysis; USE logistics_shipment_analysis;
CREATE TABLE hubs(hub_id INT AUTO_INCREMENT PRIMARY KEY,hub_name VARCHAR(80),city VARCHAR(60),region VARCHAR(40));
CREATE TABLE carriers(carrier_id INT AUTO_INCREMENT PRIMARY KEY,carrier_name VARCHAR(80));
CREATE TABLE customers(customer_id INT AUTO_INCREMENT PRIMARY KEY,customer_name VARCHAR(80));
CREATE TABLE employees(employee_id INT AUTO_INCREMENT PRIMARY KEY,employee_name VARCHAR(80),supervisor_id INT NULL,FOREIGN KEY(supervisor_id) REFERENCES employees(employee_id));
CREATE TABLE shipments(shipment_id INT AUTO_INCREMENT PRIMARY KEY,customer_id INT,carrier_id INT,origin_hub_id INT,destination_hub_id INT,shipment_date DATE,expected_delivery DATE,actual_delivery DATE NULL,shipping_cost DECIMAL(10,2),FOREIGN KEY(customer_id) REFERENCES customers(customer_id),FOREIGN KEY(carrier_id) REFERENCES carriers(carrier_id),FOREIGN KEY(origin_hub_id) REFERENCES hubs(hub_id),FOREIGN KEY(destination_hub_id) REFERENCES hubs(hub_id));
CREATE TABLE delivery_events(event_id INT AUTO_INCREMENT PRIMARY KEY,shipment_id INT,event_date DATE,event_status VARCHAR(40),FOREIGN KEY(shipment_id) REFERENCES shipments(shipment_id));
