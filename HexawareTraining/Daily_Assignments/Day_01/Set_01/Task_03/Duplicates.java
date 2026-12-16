import java.util.HashSet;

public class DuplicateOrders {

    public static void main(String[] args) {

        int[] orderId = {101, 102, 103, 104};
        int[] customerId = {501, 502, 501, 501};
        int[] amount = {500, 800, 500, 500};

        String[] time = {
            "10:30:15", "10:30:20",
            "10:30:45", "10:31:10"
        };

        HashSet<String> orders = new HashSet<>();

        for (int i = 0; i < orderId.length; i++) {

            String minute = time[i].substring(0, 5);

            String key = customerId[i] + "-" + amount[i] + "-" + minute;

            if (orders.contains(key)) {
                System.out.println("Duplicate Order: " + orderId[i]);
            } else {
                orders.add(key);
            }
        }
    }
}

/*
Output:
Duplicate Order: 103

Explanation:
HashSet stores unique combinations of customer ID,
amount and minute. Repeated keys indicate duplicates.

Time Complexity: O(n) on average
Space Complexity: O(n)

HashSet avoids unnecessary pairwise comparisons.
*/
