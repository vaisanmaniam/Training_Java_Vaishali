package Set2_Banking;

import java.util.Arrays;

public class Task1 {

    static int binarySearch(int[] arr, int key) {
        int low = 0;
        int high = arr.length - 1;
        int comparisons = 0;

        while (low <= high) {
            int mid = low + (high - low) / 2;
            comparisons++;

            if (arr[mid] == key) {
                System.out.println("Binary Search Comparisons: " + comparisons);
                return mid;
            }

            comparisons++;

            if (key < arr[mid]) {
                high = mid - 1;
            } else {
                low = mid + 1;
            }
        }

        System.out.println("Binary Search Comparisons: " + comparisons);
        return -1;
    }

    static int linearSearch(int[] arr, int key) {
        int comparisons = 0;

        for (int i = 0; i < arr.length; i++) {
            comparisons++;

            if (arr[i] == key) {
                System.out.println("Linear Search Comparisons: " + comparisons);
                return i;
            }
        }

        System.out.println("Linear Search Comparisons: " + comparisons);
        return -1;
    }

    public static void main(String[] args) {

        int[] transactionIds = new int[100000];

        for (int i = 0; i < transactionIds.length; i++) {
            transactionIds[i] = 100001 + i;
        }

        int bestCase = transactionIds[49999];
        int averageCase = transactionIds[75000];
        int worstCase = transactionIds[99999];

        System.out.println("Total Transaction IDs: " + transactionIds.length);

        System.out.println("\n--- Binary Search ---");

        System.out.println("\nBest Case:");
        binarySearch(transactionIds, bestCase);

        System.out.println("\nAverage Case:");
        binarySearch(transactionIds, averageCase);

        System.out.println("\nWorst Case:");
        binarySearch(transactionIds, worstCase);

        System.out.println("\n--- Linear Search ---");

        System.out.println("\nBest Case:");
        linearSearch(transactionIds, transactionIds[0]);

        System.out.println("\nAverage Case:");
        linearSearch(transactionIds, transactionIds[49999]);

        System.out.println("\nWorst Case:");
        linearSearch(transactionIds, transactionIds[99999]);

        System.out.println("\n--- Complexity Comparison ---");
        System.out.println("Binary Search: O(log n)");
        System.out.println("Linear Search: O(n)");
    }
}
