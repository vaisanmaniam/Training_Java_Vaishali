package com.medicart.entity;

public class Prescription {
 private int prescriptionId;
 private int customerId;
 private String documentPath;
 private Integer verifiedBy;
 private java.time.LocalDate verifiedOn;
 private String status;
 public Prescription() {}
 public Prescription(int prescriptionId, int customerId, String documentPath, Integer verifiedBy, java.time.LocalDate verifiedOn, String status) {
  this.prescriptionId=prescriptionId;
  this.customerId=customerId;
  this.documentPath=documentPath;
  this.verifiedBy=verifiedBy;
  this.verifiedOn=verifiedOn;
  this.status=status;
 }
 public int getPrescriptionId(){return prescriptionId;}
 public void setPrescriptionId(int value){this.prescriptionId=value;}
 public int getCustomerId(){return customerId;}
 public void setCustomerId(int value){this.customerId=value;}
 public String getDocumentPath(){return documentPath;}
 public void setDocumentPath(String value){this.documentPath=value;}
 public Integer getVerifiedBy(){return verifiedBy;}
 public void setVerifiedBy(Integer value){this.verifiedBy=value;}
 public java.time.LocalDate getVerifiedOn(){return verifiedOn;}
 public void setVerifiedOn(java.time.LocalDate value){this.verifiedOn=value;}
 public String getStatus(){return status;}
 public void setStatus(String value){this.status=value;}
}
