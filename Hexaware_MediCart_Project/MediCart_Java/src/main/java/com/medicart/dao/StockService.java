package com.medicart.dao;
import java.util.*;
public class StockService implements IStockService {
 private final JdbcCrudDao dao=new JdbcCrudDao("Stock","StockID","MedicineID","WarehouseID","QuantityAvailable");
 public Optional<Map<String,Object>> getById(int id)throws Exception{return dao.getById(id);}
 public List<Map<String,Object>> getAll()throws Exception{return dao.getAll();}
 public int add(Map<String,Object>d)throws Exception{return dao.add(d);}
 public boolean update(Map<String,Object>d)throws Exception{return dao.update(d);}
 public boolean delete(int id)throws Exception{return dao.delete(id);}
}
