package com.medicart.entity;

public class Stock {
 private int stockId;
 private int medicineId;
 private int warehouseId;
 private int quantityAvailable;
 public Stock() {}
 public Stock(int stockId, int medicineId, int warehouseId, int quantityAvailable) {
  this.stockId=stockId;
  this.medicineId=medicineId;
  this.warehouseId=warehouseId;
  this.quantityAvailable=quantityAvailable;
 }
 public int getStockId(){return stockId;}
 public void setStockId(int value){this.stockId=value;}
 public int getMedicineId(){return medicineId;}
 public void setMedicineId(int value){this.medicineId=value;}
 public int getWarehouseId(){return warehouseId;}
 public void setWarehouseId(int value){this.warehouseId=value;}
 public int getQuantityAvailable(){return quantityAvailable;}
 public void setQuantityAvailable(int value){this.quantityAvailable=value;}
}
