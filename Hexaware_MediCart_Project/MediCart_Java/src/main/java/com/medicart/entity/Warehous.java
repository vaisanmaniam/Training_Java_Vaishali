package com.medicart.entity;

public class Warehous {
 private int warehouseId;
 private String warehouseName;
 private String city;
 public Warehous() {}
 public Warehous(int warehouseId, String warehouseName, String city) {
  this.warehouseId=warehouseId;
  this.warehouseName=warehouseName;
  this.city=city;
 }
 public int getWarehouseId(){return warehouseId;}
 public void setWarehouseId(int value){this.warehouseId=value;}
 public String getWarehouseName(){return warehouseName;}
 public void setWarehouseName(String value){this.warehouseName=value;}
 public String getCity(){return city;}
 public void setCity(String value){this.city=value;}
}
