package Set3_Hospital;

import java.util.HashSet;
import java.util.Set;

public class Task3 {

    static class Appointment {
        int patientId;
        String slot;

        Appointment(int patientId, String slot) {
            this.patientId = patientId;
            this.slot = slot;
        }
    }

    static void findDoubleBookings(Appointment[] appointments) {

        Set<String> bookedSlots = new HashSet<>();
        boolean found = false;

        for (Appointment a : appointments) {

            String key = a.patientId + "|" + a.slot;

            if (!bookedSlots.add(key)) {
                System.out.println("Double Booking Found:");
                System.out.println("Patient ID: " + a.patientId);
                System.out.println("Slot: " + a.slot);
                found = true;
            }
        }

        if (!found) {
            System.out.println("No Double Bookings Found");
        }
    }

    public static void main(String[] args) {

        Appointment[] appointments = {
            new Appointment(101, "09:00-09:30"),
            new Appointment(102, "09:00-09:30"),
            new Appointment(103, "10:00-10:30"),
            new Appointment(101, "09:00-09:30"),
            new Appointment(104, "11:00-11:30"),
            new Appointment(102, "12:00-12:30")
        };

        findDoubleBookings(appointments);

        System.out.println("\nData Structure: HashSet");
        System.out.println("Average Time Complexity: O(n)");
        System.out.println("Space Complexity: O(n)");
    }
}
