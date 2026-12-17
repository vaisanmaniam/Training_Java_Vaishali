package Set1_Retail;
import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class Task1 {

    static class Order {
        int orderId;
        int customerId;
        double amount;
        String createdAt;

        Order(int orderId, int customerId, double amount, String createdAt) {
            this.orderId = orderId;
            this.customerId = customerId;
            this.amount = amount;
            this.createdAt = createdAt;
        }
    }

    static int linearSearch(Order[] orders, int key) {
        for (int i = 0; i < orders.length; i++) {
            if (orders[i].orderId == key) {
                return i;
            }
        }
        return -1;
    }

    static int binarySearch(Order[] orders, int key) {
        int low = 0;
        int high = orders.length - 1;

        while (low <= high) {
            int mid = (low + high) / 2;

            if (orders[mid].orderId == key) {
                return mid;
            } else if (orders[mid].orderId < key) {
                low = mid + 1;
            } else {
                high = mid - 1;
            }
        }
        return -1;
    }

    public static void main(String[] args) throws IOException {

        int n = 50000;
        Order[] orders = new Order[n];
        Random random = new Random(42);

        FileWriter writer = new FileWriter("orders.csv");
        writer.write("orderId,customerId,amount,createdAt\n");

        for (int i = 0; i < n; i++) {
            int orderId = 10000 + i;
            int customerId = 1000 + random.nextInt(5000);
            double amount = 100 + random.nextDouble() * 5000;
            String createdAt = "2026-12-17 10:00";

            orders[i] = new Order(orderId, customerId, amount, createdAt);

            writer.write(orderId + "," + customerId + "," +
                    String.format(java.util.Locale.US, "%.2f", amount) +
                    "," + createdAt + "\n");
        }

        writer.close();

        int key = 45000;

        long start = System.nanoTime();
        int linearResult = linearSearch(orders, key);
        long linearTime = System.nanoTime() - start;

        start = System.nanoTime();
        int binaryResult = binarySearch(orders, key);
        long binaryTime = System.nanoTime() - start;

        System.out.println("TOTAL ORDERS: " + n);
        System.out.println("SEARCHING ORDER ID: " + key);

        System.out.println("\nLINEAR SEARCH");
        System.out.println("Position: " + linearResult);
        System.out.println("Time: " + linearTime + " ns");

        System.out.println("\nBINARY SEARCH");
        System.out.println("Position: " + binaryResult);
        System.out.println("Time: " + binaryTime + " ns");

        System.out.println("\nCOMPARISON");
        System.out.println("Linear Search: O(n)");
        System.out.println("Binary Search: O(log n)");
        System.out.println("Binary search is faster for sorted data.");
        System.out.println("\nCSV file generated successfully!");
    }
}
