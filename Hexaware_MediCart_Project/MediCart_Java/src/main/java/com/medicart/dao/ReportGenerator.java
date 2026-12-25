package com.medicart.dao;
import com.medicart.util.DBConnection;import java.sql.*;import java.util.*;
public class ReportGenerator{
 private List<Map<String,Object>> run(String sql,Object...args)throws SQLException{
  List<Map<String,Object>>out=new ArrayList<>();try(PreparedStatement p=DBConnection.getConnection().prepareStatement(sql)){
   for(int i=0;i<args.length;i++)p.setObject(i+1,args[i]);try(ResultSet r=p.executeQuery()){ResultSetMetaData m=r.getMetaData();while(r.next()){Map<String,Object>x=new LinkedHashMap<>();for(int i=1;i<=m.getColumnCount();i++)x.put(m.getColumnLabel(i),r.getObject(i));out.add(x);}}
  }return out;
 }
 public List<Map<String,Object>> getMedicinesNearExpiry(int days)throws SQLException{return run("SELECT * FROM Medicine WHERE ExpiryDate BETWEEN CURDATE() AND DATE_ADD(CURDATE(),INTERVAL ? DAY)",days);}
 public List<Map<String,Object>> getLowStockMedicines(int n)throws SQLException{return run("SELECT s.*,m.Name FROM Stock s JOIN Medicine m ON s.MedicineID=m.MedicineID WHERE s.QuantityAvailable<?",n);}
 public List<Map<String,Object>> getPendingPrescriptions()throws SQLException{return run("SELECT * FROM Prescription WHERE Status='Pending' ORDER BY UploadedOn");}
 public List<Map<String,Object>> getMonthlyRevenueByWarehouse()throws SQLException{return run("SELECT w.WarehouseName,DATE_FORMAT(o.OrderDate,'%Y-%m') Month,SUM(o.TotalAmount) Revenue FROM `Order` o JOIN Warehous w ON o.WarehouseID=w.WarehouseID GROUP BY w.WarehouseName,Month");}
 public List<Map<String,Object>> getFrequentCustomers(int n)throws SQLException{return run("SELECT c.CustomerID,c.FirstName,c.LastName,COUNT(*) OrderCount FROM Customer c JOIN `Order` o ON c.CustomerID=o.CustomerID GROUP BY c.CustomerID,c.FirstName,c.LastName HAVING COUNT(*)>?",n);}
}
