USE retail_sales_reporting;

INSERT INTO customers (customer_name, city) VALUES
('Arun','Chennai'),
('Priya','Coimbatore'),
('Rahul','Tirupur'),
('Sneha','Madurai'),
('Karthik','Salem'),
('Divya','Erode'),
('Vijay','Chennai'),
('Meena','Bangalore'),
('Sanjay','Hyderabad'),
('Anitha','Pune');

INSERT INTO products (product_name, category, price) VALUES
('Laptop','Electronics',50000),
('Mobile','Electronics',20000),
('Headphones','Electronics',2000),
('Shirt','Fashion',1500),
('Shoes','Fashion',3000),
('Watch','Accessories',2500),
('Bag','Accessories',1800),
('Table','Furniture',8000),
('Chair','Furniture',4000),
('Bottle','Home',500);

INSERT INTO orders (customer_id, order_date) VALUES
(1,'2026-10-01'),
(1,'2026-10-05'),
(1,'2026-10-10'),
(1,'2026-10-15'),
(2,'2026-10-03'),
(2,'2026-11-05'),
(3,'2026-11-10'),
(4,'2026-11-15'),
(5,'2026-12-01'),
(6,'2026-12-05'),
(7,'2026-12-10'),
(8,'2026-12-15');

INSERT INTO order_items
(order_id, product_id, quantity, unit_price) VALUES
(1,1,1,50000),
(1,3,2,2000),
(2,2,1,20000),
(2,4,2,1500),
(3,5,1,3000),
(3,6,2,2500),
(4,7,2,1800),
(5,1,1,50000),
(5,8,1,8000),
(6,2,2,20000),
(7,3,3,2000),
(8,4,2,1500),
(9,5,2,3000),
(10,6,1,2500),
(11,8,1,8000),
(12,9,2,4000);