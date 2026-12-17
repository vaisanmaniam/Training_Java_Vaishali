package Set2_Banking;

public class Task5 {

    static class Result {
        int min;
        int max;

        Result(int min, int max) {
            this.min = min;
            this.max = max;
        }
    }

    static Result divideAndConquer(int[] arr, int low, int high) {

        if (low == high) {
            return new Result(arr[low], arr[low]);
        }

        if (high == low + 1) {
            return new Result(
                Math.min(arr[low], arr[high]),
                Math.max(arr[low], arr[high])
            );
        }

        int mid = (low + high) / 2;

        Result left = divideAndConquer(arr, low, mid);
        Result right = divideAndConquer(arr, mid + 1, high);

        int minimum = Math.min(left.min, right.min);
        int maximum = Math.max(left.max, right.max);

        return new Result(minimum, maximum);
    }

    static void bruteForce(int[] arr) {

        int min = arr[0];
        int max = arr[0];

        for (int i = 1; i < arr.length; i++) {
            if (arr[i] < min) {
                min = arr[i];
            }

            if (arr[i] > max) {
                max = arr[i];
            }
        }

        System.out.println("Brute Force Minimum: " + min);
        System.out.println("Brute Force Maximum: " + max);
    }

    public static void main(String[] args) {

        int[] transactions = {
            4500, 1200, 7800, 2300, 9000,
            1500, 6700, 3400, 1000, 8500
        };

        Result result = divideAndConquer(
            transactions, 0, transactions.length - 1
        );

        System.out.println("Divide and Conquer:");
        System.out.println("Minimum Transaction Amount: " + result.min);
        System.out.println("Maximum Transaction Amount: " + result.max);

        System.out.println("\nBrute Force:");
        bruteForce(transactions);

        System.out.println("\nDivide and Conquer Complexity: O(n)");
        System.out.println("Brute Force Complexity: O(n)");
    }
}
