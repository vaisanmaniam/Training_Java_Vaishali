USE hospital_patient_records;

INSERT INTO Department (department_name) VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Pediatrics'),
('Dermatology'),
('ENT'),
('Oncology'),
('General Medicine'),
('Urology'),
('Gynecology');

INSERT INTO Patient (patient_name, address) VALUES
('Arun Kumar','Chennai'),
('Priya Devi','Coimbatore'),
('Rahul Raj','Tirupur'),
('Sneha M','Madurai'),
('Karthik S','Salem'),
('Divya R','Erode'),
('Vijay K','Chennai'),
('Meena P','Bangalore'),
('Sanjay M','Hyderabad'),
('Anitha K','Pune');

INSERT INTO Doctor (doctor_name, department_id) VALUES
('Dr. Ravi',1),
('Dr. Kumar',2),
('Dr. Priya',3),
('Dr. Meena',4),
('Dr. Suresh',5),
('Dr. Divya',6),
('Dr. Arun',7),
('Dr. Lakshmi',8),
('Dr. Karthik',9),
('Dr. Sneha',10);

INSERT INTO Visit
(patient_id, doctor_id, visit_date, diagnosis, prescription)
VALUES
(1,1,'2026-01-10','Heart checkup','Medicine A'),
(2,2,'2026-02-15','Migraine','Medicine B'),
(3,3,'2026-03-12','Leg pain','Medicine C'),
(4,4,'2026-04-20','Fever','Medicine D'),
(5,5,'2026-05-18','Skin allergy','Medicine E'),
(6,6,'2026-06-22','Ear infection','Medicine F'),
(7,7,'2026-07-11','Tumor screening','Medicine G'),
(8,8,'2026-08-14','General checkup','Medicine H'),
(9,9,'2026-09-09','Kidney pain','Medicine I'),
(10,10,'2026-10-16','Routine checkup','Medicine J');

INSERT INTO Billing (visit_id, bill_amount) VALUES
(1,1500),(2,1200),(3,1800),(4,500),(5,900),
(6,1100),(7,2500),(8,700),(9,1600),(10,1300);