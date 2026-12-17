package Set1_Retail;

import java.util.Arrays;
import java.util.Comparator;
import java.util.Random;

public class Task2 {

    static class Order {
        int orderId;
        double amount;

        Order(int orderId, double amount) {
            this.orderId = orderId;
            this.amount = amount;
        }

        public String toString() {
            return orderId + " : " + String.format("%.2f", amount);
        }
    }

    static void bubbleSort(Order[] orders, boolean trace) {
        int n = orders.length;

        for (int i = 0; i < n - 1; i++) {
            for (int j = 0; j < n - i - 1; j++) {
                if (orders[j].amount < orders[j + 1].amount) {
                    Order temp = orders[j];
                    orders[j] = orders[j + 1];
                    orders[j + 1] = temp;
                }
            }

            if (trace && i < 3) {
                System.out.println("Pass " + (i + 1) + ": "
                        + Arrays.toString(orders));
            }
        }
    }

    static void mergeSort(Order[] orders, int left, int right) {
        if (left < right) {
            int mid = (left + right) / 2;

            mergeSort(orders, left, mid);
            mergeSort(orders, mid + 1, right);

            merge(orders, left, mid, right);
        }
    }

    static void merge(Order[] orders, int left, int mid, int right) {
        Order[] temp = new Order[right - left + 1];

        int i = left;
        int j = mid + 1;
        int k = 0;

        while (i <= mid && j <= right) {
            if (orders[i].amount >= orders[j].amount) {
                temp[k++] = orders[i++];
            } else {
                temp[k++] = orders[j++];
            }
        }

        while (i <= mid) {
            temp[k++] = orders[i++];
        }

        while (j <= right) {
            temp[k++] = orders[j++];
        }

        for (int x = 0; x < temp.length; x++) {
            orders[left + x] = temp[x];
        }
    }

    static void display(Order[] orders) {
        for (int i = 0; i < Math.min(10, orders.length); i++) {
            System.out.println(orders[i]);
        }
    }

    public static void main(String[] args) {

        Random random = new Random(42);

        Order[] sample = {
            new Order(101, 42),
            new Order(102, 17),
            new Order(103, 35),
            new Order(104, 8),
            new Order(105, 26)
        };

        System.out.println("BUBBLE SORT - FIRST THREE PASSES");
        Order[] trace = sample.clone();
        bubbleSort(trace, true);

        int n = 10000;
        Order[] orders = new Order[n];

        for (int i = 0; i < n; i++) {
            orders[i] = new Order(1000 + i,
                    100 + random.nextDouble() * 10000);
        }

        Order[] bubble = orders.clone();
        Order[] merge = orders.clone();
        Order[] builtin = orders.clone();

        long start = System.nanoTime();
        bubbleSort(bubble, false);
        long bubbleTime = System.nanoTime() - start;

        start = System.nanoTime();
        mergeSort(merge, 0, merge.length - 1);
        long mergeTime = System.nanoTime() - start;

        start = System.nanoTime();
        Arrays.sort(builtin,
                Comparator.comparingDouble((Order o) -> o.amount).reversed());
        long builtinTime = System.nanoTime() - start;

        System.out.println("\nBUBBLE SORT OUTPUT");
        display(bubble);

        System.out.println("\nMERGE SORT OUTPUT");
        display(merge);

        System.out.println("\nBUILT-IN SORT OUTPUT");
        display(builtin);

        System.out.println("\nPERFORMANCE COMPARISON");
        System.out.println("Total Records: " + n);
        System.out.println("Bubble Sort: " + bubbleTime + " ns");
        System.out.println("Merge Sort: " + mergeTime + " ns");
        System.out.println("Built-in Sort: " + builtinTime + " ns");

        System.out.println("\nTIME COMPLEXITY");
        System.out.println("Bubble Sort: O(n^2)");
        System.out.println("Merge Sort: O(n log n)");
        System.out.println("Built-in Sort: O(n log n)");

        System.out.println("\nAll sorting algorithms completed.");
    }
}
