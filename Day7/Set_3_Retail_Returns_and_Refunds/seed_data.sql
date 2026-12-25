USE retail_returns_refunds;

INSERT INTO regions(region_name) VALUES('South'),('West'),('North');
INSERT INTO stores(store_name,region_id) VALUES('Chennai Store',1),('Coimbatore Store',1),('Mumbai Store',2),('Pune Store',2),('Delhi Store',3);
INSERT INTO customers(customer_name) VALUES('Arun'),('Priya'),('Rahul'),('Sneha'),('Karthik'),('Divya');
INSERT INTO products(product_name,category) VALUES('Laptop','Electronics'),('Phone','Electronics'),('Shoes','Fashion'),('Shirt','Fashion'),('Mixer','Home'),('Watch','Accessories');
INSERT INTO employees(employee_name,manager_id,store_id) VALUES('Meena',NULL,1),('Vijay',1,1),('Anitha',1,2),('Sanjay',2,3),('Ravi',2,4),('Nila',3,5);
INSERT INTO sales(customer_id,product_id,store_id,employee_id,sale_date,quantity,sale_amount) VALUES(1,1,1,1,'2026-10-01',1,50000),(2,2,1,2,'2026-10-03',2,40000),(3,3,2,3,'2026-10-05',1,3000),(4,4,2,3,'2026-10-07',2,3000),(5,5,3,4,'2026-10-09',1,6000),(6,6,3,4,'2026-10-11',1,5000),(1,2,4,5,'2026-10-13',1,20000),(2,3,4,5,'2026-10-15',2,6000),(3,1,5,6,'2026-10-17',1,48000),(4,5,5,6,'2026-10-19',1,5500),(5,6,1,2,'2026-11-01',1,5200),(6,4,2,3,'2026-11-03',1,1600);
INSERT INTO returns(sale_id,return_date,return_quantity,return_reason) VALUES(1,'2026-10-10',1,'Damaged'),(2,'2026-10-12',1,'Wrong item'),(3,'2026-10-15',1,'Size issue'),(5,'2026-10-20',1,'Not working'),(7,'2026-10-22',1,'Changed mind'),(9,'2026-10-25',1,'Damaged'),(11,'2026-11-10',1,'Defective');
INSERT INTO refunds(return_id,refund_date,refund_amount) VALUES(1,'2026-10-12',50000),(2,'2026-10-14',20000),(3,'2026-10-18',3000),(5,'2026-10-25',20000),(6,'2026-10-28',48000);
