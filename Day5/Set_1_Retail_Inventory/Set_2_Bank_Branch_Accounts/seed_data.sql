USE bank_branch_accounts;

INSERT INTO Customer (customer_name, address) VALUES
('Arun Kumar','Chennai'),
('Priya Sharma','Coimbatore'),
('Rahul Raj','Bangalore'),
('Sneha Devi','Tirupur'),
('Karthik S','Chennai'),
('Divya R','Madurai'),
('Vijay Kumar','Salem'),
('Meena P','Erode'),
('Sanjay M','Hyderabad'),
('Anitha K','Pune');

INSERT INTO Branch (branch_name, branch_address) VALUES
('Chennai Main','Anna Salai'),
('Coimbatore Branch','RS Puram'),
('Bangalore Branch','MG Road'),
('Tirupur Branch','Avinashi Road'),
('Madurai Branch','KK Nagar');

INSERT INTO AccountType (account_type) VALUES
('SAVINGS'),('CURRENT'),('SALARY');

INSERT INTO RelationshipManager (manager_name, branch_id) VALUES
('Ramesh',1),('Kavitha',2),('Suresh',3),
('Priya',4),('Manoj',5);

INSERT INTO Account
(account_number, customer_id, account_type_id, branch_id, manager_id, balance)
VALUES
('ACC1001',1,1,1,1,25000.00),
('ACC1002',2,2,2,2,75000.00),
('ACC1003',3,1,3,3,12000.00),
('ACC1004',4,3,4,4,45000.00),
('ACC1005',5,1,1,1,55000.00),
('ACC1006',6,2,5,5,90000.00),
('ACC1007',7,1,2,2,18000.00),
('ACC1008',8,3,3,3,32000.00),
('ACC1009',9,1,4,4,15000.00),
('ACC1010',10,2,5,5,110000.00);