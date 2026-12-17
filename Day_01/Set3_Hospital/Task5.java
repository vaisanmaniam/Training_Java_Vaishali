package Set3_Hospital;

import java.util.Arrays;
import java.util.Comparator;

public class Task5 {

    static class Appointment {
        int id;
        int start;
        int end;

        Appointment(int id, int start, int end) {
            this.id = id;
            this.start = start;
            this.end = end;
        }
    }

    static int findPrevious(Appointment[] arr, int index) {
        int low = 0;
        int high = index - 1;
        int result = -1;

        while (low <= high) {
            int mid = (low + high) / 2;

            if (arr[mid].end <= arr[index].start) {
                result = mid;
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }

        return result;
    }

    static int dynamicProgramming(Appointment[] arr) {

        int n = arr.length;

        Arrays.sort(arr, Comparator.comparingInt(a -> a.end));

        int[] dp = new int[n];

        dp[0] = 1;

        for (int i = 1; i < n; i++) {

            int include = 1;
            int previous = findPrevious(arr, i);

            if (previous != -1) {
                include += dp[previous];
            }

            int exclude = dp[i - 1];

            dp[i] = Math.max(include, exclude);
        }

        return dp[n - 1];
    }

    static int greedy(Appointment[] arr) {

        Arrays.sort(arr, Comparator.comparingInt(a -> a.end));

        int count = 0;
        int lastEnd = -1;

        for (Appointment a : arr) {
            if (a.start >= lastEnd) {
                count++;
                lastEnd = a.end;
            }
        }

        return count;
    }

    public static void main(String[] args) {

        Appointment[] appointments = {
            new Appointment(101, 1, 4),
            new Appointment(102, 3, 5),
            new Appointment(103, 0, 6),
            new Appointment(104, 5, 7),
            new Appointment(105, 8, 9),
            new Appointment(106, 5, 9),
            new Appointment(107, 7, 8)
        };

        Appointment[] dpArray = appointments.clone();
        Appointment[] greedyArray = appointments.clone();

        int dpResult = dynamicProgramming(dpArray);
        int greedyResult = greedy(greedyArray);

        System.out.println("Total Appointments: " + appointments.length);

        System.out.println("\nDynamic Programming:");
        System.out.println("Maximum Appointments: " + dpResult);

        System.out.println("\nGreedy Approach:");
        System.out.println("Maximum Appointments: " + greedyResult);

        System.out.println("\nDP Complexity: O(n log n)");
        System.out.println("DP Space Complexity: O(n)");
        System.out.println("Greedy Complexity: O(n log n)");
    }
}
