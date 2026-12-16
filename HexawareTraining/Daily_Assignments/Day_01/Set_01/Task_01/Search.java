
public class OrderSearch {

    public static int linearSearch(int[] orders, int target) {

        for (int i = 0; i < orders.length; i++) {

            if (orders[i] == target) {
                return i;
            }
        }

        return -1;
    }

    public static int binarySearch(int[] orders, int target) {

        int low = 0;
        int high = orders.length - 1;

        while (low <= high) {

            int mid = low + (high - low) / 2;

            if (orders[mid] == target) {
                return mid;
            }

            else if (orders[mid] < target) {
                low = mid + 1;
            }

            else {
                high = mid - 1;
            }
        }

        return -1;
    }

    public static void main(String[] args) {

        int[] orders = new int[50000];

        // Generate 50,000 order IDs
        for (int i = 0; i < orders.length; i++) {
            orders[i] = i + 1;
        }

        int target = 45000;

        // Linear Search

        int linearResult = linearSearch(orders, target);


        // Binary Search
        
        int binaryResult = binarySearch(orders, target);




        // Display results
        System.out.println("Total Orders: " + orders.length);
        System.out.println("Searching Order ID: " + target);

        System.out.println("\nLinear Search");
        System.out.println("Found at index: " + linearResult);

        System.out.println("\nBinary Search");
        System.out.println("Found at index: " + binaryResult);
    }
}

/*
Sample Output:

Total Orders: 50000
Searching Order ID: 45000

Linear Search
Found at index: 44999

Binary Search
Found at index: 44999


Explanation:

Linear search checks each order sequentially until
the target order ID is found.

Binary search divides the sorted array into halves
and eliminates the unnecessary half in each iteration.

Linear Search:
Time Complexity  : O(n)
Space Complexity : O(1)

Binary Search:
Time Complexity  : O(log n)
Space Complexity : O(1)

Binary search is more efficient for searching large
sorted datasets because it requires fewer comparisons.

For 50,000 records, linear search may require 50,000
comparisons, whereas binary search requires at most 16.

Therefore, binary search is suitable for retrieving
orders quickly in a large retail order management system.
*/
