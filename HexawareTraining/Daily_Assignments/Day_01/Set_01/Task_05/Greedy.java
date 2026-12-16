
public class GreedyRefund {

    public static void greedy(int[] coins, int amount) {

        int count = 0;

        System.out.println("Refund Amount: " + amount);
        System.out.print("Coins Used: ");

        for (int i = 0; i < coins.length; i++) {

            while (amount >= coins[i]) {

                amount = amount - coins[i];
                count++;

                System.out.print(coins[i] + " ");
            }
        }

        System.out.println("\nTotal Coins: " + count);
    }

    public static void main(String[] args) {

        // Successful case
        int[] coins1 = {10, 5, 2, 1};

        System.out.println("Successful Case:");
        greedy(coins1, 18);

        // Failure case
        int[] coins2 = {4, 3, 1};

        System.out.println("\nFailure Case:");
        greedy(coins2, 6);
    }
}

/*
Expected Output:

Successful Case:
Refund Amount: 18
Coins Used: 10 5 2 1
Total Coins: 4

Failure Case:
Refund Amount: 6
Coins Used: 4 1 1
Total Coins: 3

Explanation:

Greedy selects the largest possible denomination
at each step.

For amount 18, greedy finds the minimum of 4 coins.

For amount 6, greedy selects 4 + 1 + 1 (3 coins),
but 3 + 3 requires only 2 coins.

Greedy makes locally optimal choices but does not
always guarantee a globally optimal solution.

Time Complexity: O(n + k)
Space Complexity: O(1)

n = number of denominations
k = number of coins selected
*/
