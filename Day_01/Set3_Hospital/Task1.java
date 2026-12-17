package Set3_Hospital;

public class Task1 {

    static class Patient {
        int patientId;
        String name;

        Patient(int patientId, String name) {
            this.patientId = patientId;
            this.name = name;
        }
    }

    static int linearSearch(Patient[] patients, int id) {
        for (int i = 0; i < patients.length; i++) {
            if (patients[i].patientId == id) {
                return i;
            }
        }
        return -1;
    }

    static int binarySearch(Patient[] patients, int id) {
        int low = 0;
        int high = patients.length - 1;

        while (low <= high) {
            int mid = (low + high) / 2;

            if (patients[mid].patientId == id) {
                return mid;
            } else if (patients[mid].patientId < id) {
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }

        return -1;
    }

    public static void main(String[] args) {

        Patient[] patients = new Patient[20000];

        for (int i = 0; i < patients.length; i++) {
            patients[i] = new Patient(1001 + i, "Patient" + (i + 1));
        }

        int[] searchIds = new int[1000];

        for (int i = 0; i < searchIds.length; i++) {
            searchIds[i] = 1001 + (i * 19);
        }

        long start = System.nanoTime();

        for (int id : searchIds) {
            linearSearch(patients, id);
        }

        long linearTime = System.nanoTime() - start;

        start = System.nanoTime();

        for (int id : searchIds) {
            binarySearch(patients, id);
        }

        long binaryTime = System.nanoTime() - start;

        System.out.println("Total Patients: " + patients.length);
        System.out.println("Total Lookups: " + searchIds.length);

        System.out.println("\nLinear Search Time: " + linearTime + " ns");
        System.out.println("Binary Search Time: " + binaryTime + " ns");

        System.out.println("\nLinear Search Complexity: O(n)");
        System.out.println("Binary Search Complexity: O(log n)");
    }
}
