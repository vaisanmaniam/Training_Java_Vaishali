package com.medicart.entity;

public class Medicine {
 private int medicineId;
 private String name;
 private boolean requiresPrescription;
 private double price;
 private java.time.LocalDate expiryDate;
 private int warehouseId;
 public Medicine() {}
 public Medicine(int medicineId, String name, boolean requiresPrescription, double price, java.time.LocalDate expiryDate, int warehouseId) {
  this.medicineId=medicineId;
  this.name=name;
  this.requiresPrescription=requiresPrescription;
  this.price=price;
  this.expiryDate=expiryDate;
  this.warehouseId=warehouseId;
 }
 public int getMedicineId(){return medicineId;}
 public void setMedicineId(int value){this.medicineId=value;}
 public String getName(){return name;}
 public void setName(String value){this.name=value;}
 public boolean isRequiresPrescription(){return requiresPrescription;}
 public void setRequiresPrescription(boolean value){this.requiresPrescription=value;}
 public double getPrice(){return price;}
 public void setPrice(double value){this.price=value;}
 public java.time.LocalDate getExpiryDate(){return expiryDate;}
 public void setExpiryDate(java.time.LocalDate value){this.expiryDate=value;}
 public int getWarehouseId(){return warehouseId;}
 public void setWarehouseId(int value){this.warehouseId=value;}
}
