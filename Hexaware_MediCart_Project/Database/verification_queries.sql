USE MediCartDB;
SHOW TABLES;
SELECT 'Customer' TableName,COUNT(*) RowsCount FROM Customer
UNION ALL SELECT 'Medicine',COUNT(*) FROM Medicine
UNION ALL SELECT 'Warehous',COUNT(*) FROM Warehous
UNION ALL SELECT 'Stock',COUNT(*) FROM Stock
UNION ALL SELECT 'Prescription',COUNT(*) FROM Prescription
UNION ALL SELECT '`Order`',COUNT(*) FROM `Order`;
SELECT * FROM Customer;
SELECT * FROM Stock LIMIT 20;
