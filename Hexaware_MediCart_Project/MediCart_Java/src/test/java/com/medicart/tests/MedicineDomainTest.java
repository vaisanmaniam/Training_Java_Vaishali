package com.medicart.tests;
import com.medicart.entity.*;import org.junit.jupiter.api.Test;import java.time.LocalDate;
import static org.junit.jupiter.api.Assertions.*;
class MedicineDomainTest{
 @Test void negativePriceRejected(){assertThrows(IllegalArgumentException.class,()->new OverTheCounterMedicine(1,"Test",-1,LocalDate.now().plusDays(5)));}
 @Test void expiredMedicineDetected(){assertTrue(new OverTheCounterMedicine(1,"Old",10,LocalDate.now().minusDays(1)).isExpired());}
 @Test void otcNeedsNoPrescription(){assertDoesNotThrow(()->new OverTheCounterMedicine(1,"Paracetamol",10,LocalDate.now().plusDays(5)).addToCart(null));}
 @Test void prescriptionMedicineNeedsApproval(){assertThrows(IllegalStateException.class,()->new PrescriptionMedicine(2,"Amoxicillin",20,LocalDate.now().plusDays(5)).addToCart(null));}
 @Test void approvedPrescriptionAccepted(){Prescription p=new Prescription();p.setStatus("Approved");assertDoesNotThrow(()->new PrescriptionMedicine(2,"Amoxicillin",20,LocalDate.now().plusDays(5)).addToCart(p));}
}
