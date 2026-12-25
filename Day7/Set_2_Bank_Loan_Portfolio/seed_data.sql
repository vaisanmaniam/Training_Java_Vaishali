USE bank_loan_portfolio;

INSERT INTO branches(branch_name,city) VALUES('Chennai Main','Chennai'),('Coimbatore','Coimbatore'),('Madurai','Madurai'),('Salem','Salem'),('Erode','Erode');
INSERT INTO customers(customer_name,city) VALUES('Arun','Chennai'),('Priya','Coimbatore'),('Rahul','Madurai'),('Sneha','Chennai'),('Karthik','Salem'),('Divya','Erode');
INSERT INTO employees(employee_name) VALUES('Officer A'),('Officer B'),('Officer C');
INSERT INTO loans(customer_id,branch_id,employee_id,loan_amount,interest_rate,loan_date) VALUES(1,1,1,500000,9.5,'2026-01-10'),(1,2,2,250000,10,'2026-03-15'),(2,2,2,300000,8.5,'2026-02-01'),(3,3,3,700000,9,'2026-04-20'),(4,1,1,150000,11,'2026-05-05'),(5,4,2,900000,8,'2026-06-12'),(6,4,3,200000,12,'2026-07-01');
INSERT INTO repayments(loan_id,repayment_date,amount,instalment_no) VALUES(1,'2026-08-01',15000,1),(1,'2026-09-01',15000,2),(1,'2026-10-01',15000,3),(1,'2026-11-01',15000,4),(2,'2026-09-15',8000,1),(2,'2026-10-15',8000,2),(3,'2026-10-01',10000,1),(4,'2026-10-20',20000,1),(5,'2026-11-05',5000,1),(6,'2026-11-12',25000,1);
INSERT INTO guarantors(loan_id,guarantor_customer_id) VALUES(1,2),(2,1),(3,4),(4,5),(5,1),(6,3);
