package Set2_Banking;

import java.util.Arrays;

public class Task2 {

    static class Transaction {
        int id;
        long postingDate;

        Transaction(int id, long postingDate) {
            this.id = id;
            this.postingDate = postingDate;
        }

        public String toString() {
            return "Transaction ID: " + id + ", Posting Date: " + postingDate;
        }
    }

    static void insertionSort(Transaction[] arr) {
        for (int i = 1; i < arr.length; i++) {
            Transaction key = arr[i];
            int j = i - 1;

            while (j >= 0 && arr[j].postingDate > key.postingDate) {
                arr[j + 1] = arr[j];
                j--;
            }

            arr[j + 1] = key;
        }
    }

    static void mergeSort(Transaction[] arr, int left, int right) {
        if (left < right) {
            int mid = (left + right) / 2;

            mergeSort(arr, left, mid);
            mergeSort(arr, mid + 1, right);

            merge(arr, left, mid, right);
        }
    }

    static void merge(Transaction[] arr, int left, int mid, int right) {
        Transaction[] temp = new Transaction[right - left + 1];

        int i = left;
        int j = mid + 1;
        int k = 0;

        while (i <= mid && j <= right) {
            if (arr[i].postingDate <= arr[j].postingDate) {
                temp[k++] = arr[i++];
            } else {
                temp[k++] = arr[j++];
            }
        }

        while (i <= mid) {
            temp[k++] = arr[i++];
        }

        while (j <= right) {
            temp[k++] = arr[j++];
        }

        for (i = 0; i < temp.length; i++) {
            arr[left + i] = temp[i];
        }
    }

    static void display(Transaction[] arr) {
        for (Transaction t : arr) {
            System.out.println(t);
        }
    }

    public static void main(String[] args) {

        Transaction[] transactions = {
            new Transaction(101, 5000),
            new Transaction(102, 3000),
            new Transaction(103, 5000),
            new Transaction(104, 2000),
            new Transaction(105, 4000)
        };

        Transaction[] insertionArray = Arrays.copyOf(transactions, transactions.length);
        Transaction[] mergeArray = Arrays.copyOf(transactions, transactions.length);

        System.out.println("Insertion Sort:");
        insertionSort(insertionArray);
        display(insertionArray);

        System.out.println("\nMerge Sort:");
        mergeSort(mergeArray, 0, mergeArray.length - 1);
        display(mergeArray);

        System.out.println("\nStability: Both algorithms are stable.");
        System.out.println("Transactions with the same timestamp retain their original order.");

        System.out.println("\nInsertion Sort Complexity: O(n^2)");
        System.out.println("Merge Sort Complexity: O(n log n)");
    }
}
