package com.medicart.exception;
public class InvalidMedicineDataException extends Exception {
 public InvalidMedicineDataException(String message){super(message);}
 public InvalidMedicineDataException(String message,Throwable cause){super(message,cause);}
}
