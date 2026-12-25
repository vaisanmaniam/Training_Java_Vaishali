package com.medicart.entity;

public class MediCartOrder {
 private int orderId;
 private int customerId;
 private java.time.LocalDateTime orderDate;
 private Integer prescriptionId;
 private String status;
 private double totalAmount;
 private int warehouseId;
 public MediCartOrder() {}
 public MediCartOrder(int orderId, int customerId, java.time.LocalDateTime orderDate, Integer prescriptionId, String status, double totalAmount, int warehouseId) {
  this.orderId=orderId;
  this.customerId=customerId;
  this.orderDate=orderDate;
  this.prescriptionId=prescriptionId;
  this.status=status;
  this.totalAmount=totalAmount;
  this.warehouseId=warehouseId;
 }
 public int getOrderId(){return orderId;}
 public void setOrderId(int value){this.orderId=value;}
 public int getCustomerId(){return customerId;}
 public void setCustomerId(int value){this.customerId=value;}
 public java.time.LocalDateTime getOrderDate(){return orderDate;}
 public void setOrderDate(java.time.LocalDateTime value){this.orderDate=value;}
 public Integer getPrescriptionId(){return prescriptionId;}
 public void setPrescriptionId(Integer value){this.prescriptionId=value;}
 public String getStatus(){return status;}
 public void setStatus(String value){this.status=value;}
 public double getTotalAmount(){return totalAmount;}
 public void setTotalAmount(double value){this.totalAmount=value;}
 public int getWarehouseId(){return warehouseId;}
 public void setWarehouseId(int value){this.warehouseId=value;}
}
