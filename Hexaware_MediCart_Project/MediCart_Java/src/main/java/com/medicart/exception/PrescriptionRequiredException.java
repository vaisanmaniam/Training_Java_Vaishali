package com.medicart.exception;
public class PrescriptionRequiredException extends Exception {
 public PrescriptionRequiredException(String message){super(message);}
 public PrescriptionRequiredException(String message,Throwable cause){super(message,cause);}
}
