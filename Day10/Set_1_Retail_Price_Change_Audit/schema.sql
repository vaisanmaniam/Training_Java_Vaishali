CREATE DATABASE IF NOT EXISTS day10_retail; USE day10_retail;
DROP TABLE IF EXISTS price_audit; DROP TABLE IF EXISTS product_price;
CREATE TABLE product_price(product_id INT PRIMARY KEY,product_name VARCHAR(100),cost_price DECIMAL(10,2) NOT NULL,selling_price DECIMAL(10,2) NOT NULL,CHECK(cost_price>=0),CHECK(selling_price>=0));
CREATE TABLE price_audit(audit_id BIGINT AUTO_INCREMENT PRIMARY KEY,product_id INT NOT NULL,old_price DECIMAL(10,2),new_price DECIMAL(10,2),changed_by VARCHAR(288),changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(product_id) REFERENCES product_price(product_id));
INSERT INTO product_price VALUES(1,'Keyboard',400,650),(2,'Mouse',150,250),(3,'Monitor',5000,6500),(4,'Webcam',800,1200),(5,'Headset',600,950);
