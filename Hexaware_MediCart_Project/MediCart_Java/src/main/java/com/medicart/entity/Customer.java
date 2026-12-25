package com.medicart.entity;

public class Customer {
 private int customerId;
 private String firstName;
 private String lastName;
 private String email;
 private String address;
 public Customer() {}
 public Customer(int customerId, String firstName, String lastName, String email, String address) {
  this.customerId=customerId;
  this.firstName=firstName;
  this.lastName=lastName;
  this.email=email;
  this.address=address;
 }
 public int getCustomerId(){return customerId;}
 public void setCustomerId(int value){this.customerId=value;}
 public String getFirstName(){return firstName;}
 public void setFirstName(String value){this.firstName=value;}
 public String getLastName(){return lastName;}
 public void setLastName(String value){this.lastName=value;}
 public String getEmail(){return email;}
 public void setEmail(String value){this.email=value;}
 public String getAddress(){return address;}
 public void setAddress(String value){this.address=value;}
}
