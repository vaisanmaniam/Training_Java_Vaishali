package Set2_Banking;

import java.util.*;

public class Task3 {

    static class Transaction {
        String account;
        double amount;
        String merchant;
        long timestamp;

        Transaction(String account, double amount, String merchant, long timestamp) {
            this.account = account;
            this.amount = amount;
            this.merchant = merchant;
            this.timestamp = timestamp;
        }
    }

    static void findDuplicates(Transaction[] transactions) {

        Map<String, List<Long>> map = new HashMap<>();
        boolean found = false;

        for (Transaction t : transactions) {

            String key = t.account + "|" + t.amount + "|" + t.merchant;

            List<Long> times = map.getOrDefault(key, new ArrayList<>());

            for (long time : times) {
                if (Math.abs(t.timestamp - time) <= 60) {
                    System.out.println("Duplicate Posting Found:");
                    System.out.println("Account: " + t.account);
                    System.out.println("Amount: " + t.amount);
                    System.out.println("Merchant: " + t.merchant);
                    System.out.println("Time Difference: " +
                            Math.abs(t.timestamp - time) + " seconds");
                    System.out.println();
                    found = true;
                    break;
                }
            }

            times.add(t.timestamp);
            map.put(key, times);
        }

        if (!found) {
            System.out.println("No Duplicate Postings Found");
        }
    }

    public static void main(String[] args) {

        Transaction[] transactions = {
            new Transaction("ACC101", 5000, "Amazon", 1000),
            new Transaction("ACC102", 3000, "Flipkart", 1100),
            new Transaction("ACC101", 5000, "Amazon", 1045),
            new Transaction("ACC103", 2000, "Walmart", 1200),
            new Transaction("ACC102", 3000, "Flipkart", 1250)
        };

        findDuplicates(transactions);

        System.out.println("Data Structure: HashMap");
        System.out.println("Average Time Complexity: O(n)");
        System.out.println("Space Complexity: O(n)");
    }
}
