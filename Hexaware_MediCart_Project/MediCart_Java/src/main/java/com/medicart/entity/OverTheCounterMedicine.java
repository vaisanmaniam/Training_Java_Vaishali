package com.medicart.entity;
import java.time.LocalDate;
public class OverTheCounterMedicine extends AbstractMedicine implements CartItem{
 public OverTheCounterMedicine(int id,String n,double p,LocalDate e){super(id,n,p,e);}
 public void addToCart(Prescription rx){if(isExpired())throw new IllegalStateException("Expired medicine");System.out.println(name+" added to cart");}
}
