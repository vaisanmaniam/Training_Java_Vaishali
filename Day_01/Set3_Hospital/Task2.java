package Set3_Hospital;

public class Task2 {

    static class Appointment {
        int patientId;
        int urgency;
        int arrivalTime;

        Appointment(int patientId, int urgency, int arrivalTime) {
            this.patientId = patientId;
            this.urgency = urgency;
            this.arrivalTime = arrivalTime;
        }

        public String toString() {
            return "Patient: " + patientId +
                   ", Urgency: " + urgency +
                   ", Arrival: " + arrivalTime;
        }
    }

    static int selectionSwaps = 0;
    static int quickSwaps = 0;

    static boolean comesFirst(Appointment a, Appointment b) {
        if (a.urgency != b.urgency) {
            return a.urgency < b.urgency;
        }
        return a.arrivalTime < b.arrivalTime;
    }

    static void selectionSort(Appointment[] arr) {
        for (int i = 0; i < arr.length - 1; i++) {
            int min = i;

            for (int j = i + 1; j < arr.length; j++) {
                if (comesFirst(arr[j], arr[min])) {
                    min = j;
                }
            }

            if (min != i) {
                Appointment temp = arr[i];
                arr[i] = arr[min];
                arr[min] = temp;
                selectionSwaps++;
            }
        }
    }

    static void quickSort(Appointment[] arr, int low, int high) {
        if (low < high) {
            int pivot = partition(arr, low, high);
            quickSort(arr, low, pivot - 1);
            quickSort(arr, pivot + 1, high);
        }
    }

    static int partition(Appointment[] arr, int low, int high) {
        Appointment pivot = arr[high];
        int i = low - 1;

        for (int j = low; j < high; j++) {
            if (comesFirst(arr[j], pivot) ||
                (arr[j].urgency == pivot.urgency &&
                 arr[j].arrivalTime == pivot.arrivalTime)) {

                i++;

                if (i != j) {
                    Appointment temp = arr[i];
                    arr[i] = arr[j];
                    arr[j] = temp;
                    quickSwaps++;
                }
            }
        }

        if (i + 1 != high) {
            Appointment temp = arr[i + 1];
            arr[i + 1] = arr[high];
            arr[high] = temp;
            quickSwaps++;
        }

        return i + 1;
    }

    static void display(Appointment[] arr) {
        for (Appointment a : arr) {
            System.out.println(a);
        }
    }

    public static void main(String[] args) {

        Appointment[] data = {
            new Appointment(101, 3, 900),
            new Appointment(102, 1, 830),
            new Appointment(103, 2, 850),
            new Appointment(104, 1, 800),
            new Appointment(105, 3, 815),
            new Appointment(106, 2, 810)
        };

        Appointment[] selectionArray = data.clone();
        Appointment[] quickArray = data.clone();

        long start = System.nanoTime();
        selectionSort(selectionArray);
        long selectionTime = System.nanoTime() - start;

        start = System.nanoTime();
        quickSort(quickArray, 0, quickArray.length - 1);
        long quickTime = System.nanoTime() - start;

        System.out.println("Selection Sort Result:");
        display(selectionArray);

        System.out.println("\nQuick Sort Result:");
        display(quickArray);

        System.out.println("\nSelection Sort Swaps: " + selectionSwaps);
        System.out.println("Quick Sort Swaps: " + quickSwaps);

        System.out.println("Selection Sort Time: " + selectionTime + " ns");
        System.out.println("Quick Sort Time: " + quickTime + " ns");

        System.out.println("\nSelection Sort Complexity: O(n^2)");
        System.out.println("Quick Sort Average Complexity: O(n log n)");
        System.out.println("Quick Sort Worst Complexity: O(n^2)");
    }
}
