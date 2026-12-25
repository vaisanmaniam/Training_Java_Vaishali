package com.medicart.exception;
public class PrescriptionAlreadyVerifiedException extends Exception {
 public PrescriptionAlreadyVerifiedException(String message){super(message);}
 public PrescriptionAlreadyVerifiedException(String message,Throwable cause){super(message,cause);}
}
