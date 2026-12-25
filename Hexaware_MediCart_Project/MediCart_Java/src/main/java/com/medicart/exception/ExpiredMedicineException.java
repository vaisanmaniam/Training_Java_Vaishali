package com.medicart.exception;
public class ExpiredMedicineException extends Exception {
 public ExpiredMedicineException(String message){super(message);}
 public ExpiredMedicineException(String message,Throwable cause){super(message,cause);}
}
