package Set1_Retail;

import java.util.*;

public class Task3 {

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

    static void detectDuplicates(Order[] orders) {

        HashMap<String, Integer> map = new HashMap<>();

        boolean found = false;

        for (Order order : orders) {

            String minute = order.createdAt.substring(0, 16);

            String key = order.customerId + "|" +
                    String.format(Locale.US, "%.2f", order.amount) +
                    "|" + minute;

            if (map.containsKey(key)) {
                System.out.println("Duplicate Order Found:");
                System.out.println("Original Order ID: " + map.get(key));
                System.out.println("Duplicate Order ID: " + order.orderId);
                System.out.println("Customer ID: " + order.customerId);
                System.out.println("Amount: " + order.amount);
                System.out.println("Time: " + minute);
                System.out.println();

                found = true;
            } else {
                map.put(key, order.orderId);
            }
        }

        if (!found) {
            System.out.println("No duplicate orders found.");
        }
    }

    public static void main(String[] args) {

        Order[] orders = {
            new Order(101, 1001, 500.00, "2026-12-17 10:15:10"),
            new Order(102, 1002, 700.00, "2026-12-17 10:16:20"),
            new Order(103, 1001, 500.00, "2026-12-17 10:15:45"),
            new Order(104, 1003, 900.00, "2026-12-17 10:18:30"),
            new Order(105, 1002, 700.00, "2026-12-17 10:16:50"),
            new Order(106, 1001, 500.00, "2026-12-17 10:17:10"),
            new Order(107, 1004, 300.00, "2026-12-17 10:19:15")
        };

        System.out.println("RETAIL ORDER DUPLICATE DETECTION");
        System.out.println("--------------------------------");

        System.out.println("Total Orders: " + orders.length);
        System.out.println();

        detectDuplicates(orders);

        System.out.println("TIME COMPLEXITY: O(n)");
        System.out.println("SPACE COMPLEXITY: O(n)");
        System.out.println("DATA STRUCTURE: HashMap");
    }
}
