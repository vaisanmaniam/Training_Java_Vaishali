package com.medicart.entity;
import java.time.LocalDate;
public class PrescriptionMedicine extends AbstractMedicine implements CartItem{
 public PrescriptionMedicine(int id,String n,double p,LocalDate e){super(id,n,p,e);}
 public void addToCart(Prescription rx){if(isExpired())throw new IllegalStateException("Expired medicine");if(rx==null||!"Approved".equalsIgnoreCase(rx.getStatus()))throw new IllegalStateException("Approved prescription required");System.out.println(name+" added to cart");}
}
