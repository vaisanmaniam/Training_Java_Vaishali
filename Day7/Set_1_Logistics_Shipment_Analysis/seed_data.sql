USE logistics_shipment_analysis;

INSERT INTO hubs(hub_name,city,region) VALUES('Chennai','Chennai','South'),('Coimbatore','Coimbatore','South'),('Bengaluru','Bengaluru','South'),('Mumbai','Mumbai','West'),('Delhi','Delhi','North'),('Kochi','Kochi','South');
INSERT INTO carriers(carrier_name) VALUES('FastTrack'),('BlueDart'),('SafeShip'),('QuickMove');
INSERT INTO customers(customer_name) VALUES('Arun'),('Priya'),('Rahul'),('Sneha'),('Karthik'),('Divya');
INSERT INTO employees(employee_name,supervisor_id) VALUES('Meena',NULL),('Vijay',1),('Anitha',1),('Sanjay',2),('Ravi',2),('Nila',3);
INSERT INTO shipments(customer_id,carrier_id,origin_hub_id,destination_hub_id,shipment_date,expected_delivery,actual_delivery,shipping_cost) VALUES
(1,1,1,2,'2026-10-01','2026-10-03','2026-10-07',450),(2,2,2,3,'2026-10-02','2026-10-04','2026-10-04',300),(3,3,3,4,'2026-10-05','2026-10-08','2026-10-12',700),(4,1,1,5,'2026-10-08','2026-10-11','2026-10-10',900),(5,2,4,1,'2026-10-10','2026-10-13','2026-10-18',650),(6,4,5,2,'2026-10-12','2026-10-15','2026-10-15',800),(1,3,2,4,'2026-11-01','2026-11-04','2026-11-04',550),(2,1,3,5,'2026-11-03','2026-11-06',NULL,600),(3,2,4,3,'2026-11-05','2026-11-08','2026-11-10',350),(4,4,1,3,'2026-11-10','2026-11-13','2026-11-17',500);
INSERT INTO delivery_events(shipment_id,event_date,event_status) VALUES(1,'2026-10-01','Dispatched'),(1,'2026-10-07','Delivered'),(2,'2026-10-04','Delivered'),(3,'2026-10-12','Delivered'),(4,'2026-10-10','Delivered'),(5,'2026-10-18','Delivered'),(6,'2026-10-15','Delivered'),(7,'2026-11-04','Delivered'),(9,'2026-11-10','Delivered');
