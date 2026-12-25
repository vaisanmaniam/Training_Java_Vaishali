package com.medicart.entity;
import java.time.LocalDate;
public abstract class AbstractMedicine{
 protected int medicineId;protected String name;protected double price;protected LocalDate expiryDate;
 protected AbstractMedicine(int id,String name,double price,LocalDate expiry){
  if(name==null||name.isBlank()||price<0)throw new IllegalArgumentException("Name required and price cannot be negative");
  medicineId=id;this.name=name;this.price=price;expiryDate=expiry;
 }
 public boolean isExpired(){return expiryDate!=null&&expiryDate.isBefore(LocalDate.now());}
 public boolean isNearExpiry(int days){return expiryDate!=null&&!isExpired()&&!expiryDate.isAfter(LocalDate.now().plusDays(days));}
 public double getPrice(){return price;}public String getName(){return name;}
}
