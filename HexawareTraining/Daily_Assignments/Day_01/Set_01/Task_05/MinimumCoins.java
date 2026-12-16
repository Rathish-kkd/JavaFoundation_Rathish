
public class DPRefund {

    public static void minCoins(int[] coins, int amount) {

        int[] dp = new int[amount + 1];
        int[] selected = new int[amount + 1];

        dp[0] = 0;

        for (int i = 1; i <= amount; i++) {
            dp[i] = amount + 1;
        }

        for (int i = 1; i <= amount; i++) {

            for (int j = 0; j < coins.length; j++) {

                if (coins[j] <= i) {

                    if (dp[i - coins[j]] + 1 < dp[i]) {

                        dp[i] = dp[i - coins[j]] + 1;
                        selected[i] = coins[j];
                    }
                }
            }
        }

        System.out.println("Refund Amount: " + amount);
        System.out.println("Minimum Coins: " + dp[amount]);

        System.out.print("Coins Used: ");

        while (amount > 0) {

            System.out.print(selected[amount] + " ");
            amount = amount - selected[amount];
        }

        System.out.println();
    }

    public static void main(String[] args) {

        int[] coins = {4, 3, 1};
        int amount = 6;

        minCoins(coins, amount);
    }
}

/*
Expected Output:

Refund Amount: 6
Minimum Coins: 2
Coins Used: 3 3

Explanation:

Dynamic programming stores the minimum coins required
for every amount in the dp array.

It evaluates all possible denominations instead of
always selecting the largest one.

For amount 6, DP selects 3 + 3, requiring only 2 coins.

Time Complexity: O(n * amount)
Space Complexity: O(amount)

n = number of denominations
*/
