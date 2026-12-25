CREATE DATABASE IF NOT EXISTS day8_retail_reservation;
USE day8_retail_reservation;

CREATE TABLE categories (
  category_id INT PRIMARY KEY,
  category_name VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(100) NOT NULL,
  category_id INT NOT NULL,
  stock_quantity INT NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,
  FOREIGN KEY(category_id) REFERENCES categories(category_id),
  CHECK(stock_quantity >= 0),
  CHECK(unit_price >= 0)
) ENGINE=InnoDB;

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  order_status ENUM('PLACED','CANCELLED','PAID') NOT NULL DEFAULT 'PLACED',
  FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

CREATE TABLE order_lines (
  order_line_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,
  FOREIGN KEY(order_id) REFERENCES orders(order_id),
  FOREIGN KEY(product_id) REFERENCES products(product_id),
  CHECK(quantity > 0),
  CHECK(unit_price >= 0)
) ENGINE=InnoDB;

CREATE TABLE sales_monthly (
  product_id INT NOT NULL,
  sales_month DATE NOT NULL,
  units_sold INT NOT NULL,
  sales_amount DECIMAL(12,2) NOT NULL,
  PRIMARY KEY(product_id,sales_month),
  FOREIGN KEY(product_id) REFERENCES products(product_id),
  CHECK(units_sold >= 0),
  CHECK(sales_amount >= 0)
) ENGINE=InnoDB;

INSERT INTO categories VALUES
(1,'Electronics'),(2,'Home'),(3,'Fashion');

INSERT INTO products VALUES
(101,'Laptop',1,12,55000),
(102,'Mobile Phone',1,8,18000),
(103,'Headphones',1,30,2500),
(201,'Mixer',2,6,4500),
(202,'Vacuum Cleaner',2,18,9000),
(301,'Shoes',3,25,3000),
(302,'Jacket',3,4,5000);

INSERT INTO customers VALUES
(501,'Arun Kumar'),(502,'Priya S'),(503,'Rahul M');

INSERT INTO sales_monthly VALUES
(101,'2026-09-01',8,440000),(101,'2026-10-01',10,550000),(101,'2026-11-01',12,660000),
(102,'2026-09-01',12,216000),(102,'2026-10-01',9,162000),(102,'2026-11-01',15,270000),
(103,'2026-09-01',20,50000),(103,'2026-10-01',22,55000),(103,'2026-11-01',18,45000),
(201,'2026-09-01',4,18000),(201,'2026-10-01',5,22500),(201,'2026-11-01',6,27000),
(202,'2026-09-01',3,27000),(202,'2026-10-01',4,36000),(202,'2026-11-01',5,45000),
(301,'2026-09-01',10,30000),(301,'2026-10-01',12,36000),(301,'2026-11-01',9,27000),
(302,'2026-09-01',2,10000),(302,'2026-10-01',3,15000),(302,'2026-11-01',4,20000);
