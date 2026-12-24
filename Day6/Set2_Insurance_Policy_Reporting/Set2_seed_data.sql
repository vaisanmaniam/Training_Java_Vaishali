USE insurance_policy_reporting;

INSERT INTO customers (customer_name,date_of_birth,city) VALUES
('Arun Kumar','1988-04-12','Chennai'),('Priya S','1992-08-23','Coimbatore'),
('Rahul M','1979-01-05','Tirupur'),('Sneha R','1998-11-17','Chennai'),
('Karthik P','1968-06-30','Madurai'),('Divya K','1985-03-09','Salem'),
('Vijay S','1995-09-14','Coimbatore'),('Meena R','1972-12-02','Erode'),
('Sanjay T','2001-02-21','Chennai'),('Anitha V','1990-07-19','Bengaluru');

INSERT INTO agents (agent_name,branch_city) VALUES
('Agent A','Chennai'),('Agent B','Coimbatore'),('Agent C','Madurai'),
('Agent D','Salem'),('Agent E','Bengaluru');

INSERT INTO products (product_name) VALUES
('Health'),('Motor'),('Life'),('Travel');

INSERT INTO policies
(policy_number,customer_id,product_id,agent_id,start_date,expiry_date,policy_status) VALUES
('POL-10001',1,1,1,'2026-01-01','2026-12-28','ACTIVE'),
('POL-10002',2,2,2,'2026-02-10','2027-01-05','ACTIVE'),
('POL-10003',3,3,1,'2026-03-15','2027-01-20','ACTIVE'),
('POL-10004',4,1,3,'2026-10-05','2027-10-04','ACTIVE'),
('POL-10005',5,2,2,'2026-10-12','2027-10-11','ACTIVE'),
('POL-10006',6,3,4,'2026-11-01','2027-10-31','ACTIVE'),
('POL-10007',7,4,5,'2026-11-15','2027-11-14','ACTIVE'),
('POL-10008',8,1,3,'2026-12-01','2027-11-30','ACTIVE'),
('POL-10009',9,2,4,'2026-12-10','2027-12-09','ACTIVE'),
('POL-10010',10,4,5,'2026-12-15','2027-12-14','ACTIVE');

INSERT INTO premiums (policy_id,premium_amount,payment_date,payment_status) VALUES
(1,12000,'2026-01-01','PAID'),(2,18000,'2026-02-10','PAID'),
(3,25000,'2026-03-15','PAID'),(4,15000,'2026-10-05','PAID'),
(5,20000,'2026-10-12','PAID'),(6,30000,'2026-11-01','PAID'),
(7,8000,'2026-11-15','PAID'),(8,14000,'2026-12-01','PENDING'),
(9,22000,'2026-12-10','PAID'),(10,9000,'2026-12-15','PAID');

INSERT INTO claims (policy_id,claim_date,claim_amount,claim_status) VALUES
(1,'2026-05-10',4000,'SETTLED'),(2,'2026-06-12',12000,'APPROVED'),
(3,'2026-07-20',5000,'SETTLED'),(4,'2026-11-01',10000,'APPROVED'),
(5,'2026-11-15',15000,'FILED'),(6,'2026-12-01',20000,'SETTLED'),
(7,'2026-12-05',1000,'REJECTED'),(9,'2026-12-18',6000,'FILED');
