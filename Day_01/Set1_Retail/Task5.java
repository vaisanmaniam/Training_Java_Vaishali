package Set1_Retail;

import java.util.Arrays;

public class Task5 {

    public static int greedy(int[] coins, int amount) {

        Arrays.sort(coins);
        int count = 0;

        for (int i = coins.length - 1; i >= 0; i--) {
            while (amount >= coins[i]) {
                amount -= coins[i];
                count++;
            }
        }

        if (amount != 0) {
            return -1;
        }

        return count;
    }

    public static int dynamicProgramming(int[] coins, int amount) {

        int[] dp = new int[amount + 1];

        Arrays.fill(dp, amount + 1);
        dp[0] = 0;

        for (int i = 1; i <= amount; i++) {

            for (int coin : coins) {

                if (coin <= i) {
                    dp[i] = Math.min(dp[i], 1 + dp[i - coin]);
                }
            }
        }

        if (dp[amount] > amount) {
            return -1;
        }

        return dp[amount];
    }

    public static void main(String[] args) {

        int[] coins = {1, 3, 4};
        int amount = 6;

        System.out.println("REFUND AMOUNT: " + amount);
        System.out.println("DENOMINATIONS: " + Arrays.toString(coins));

        int greedyResult = greedy(coins.clone(), amount);

        int dpResult = dynamicProgramming(coins, amount);

        System.out.println("\nGREEDY APPROACH");
        System.out.println("Minimum coins: " + greedyResult);
        System.out.println("Coins selected: 4 + 1 + 1");

        System.out.println("\nDYNAMIC PROGRAMMING APPROACH");
        System.out.println("Minimum coins: " + dpResult);
        System.out.println("Coins selected: 3 + 3");

        System.out.println("\nCOMPARISON");
        System.out.println("Greedy result: " + greedyResult);
        System.out.println("DP result: " + dpResult);

        System.out.println("\nTIME COMPLEXITY");
        System.out.println("Greedy: O(n log n + amount)");
        System.out.println("Dynamic Programming: O(amount * n)");

        System.out.println("\nSPACE COMPLEXITY");
        System.out.println("Greedy: O(1) auxiliary space");
        System.out.println("Dynamic Programming: O(amount)");

        System.out.println("\nTASK COMPLETED");
    }
}
