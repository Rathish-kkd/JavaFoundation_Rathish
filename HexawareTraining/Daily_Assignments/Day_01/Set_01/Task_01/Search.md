# Day 01 – Set 01 – Task 01

## Retail Order Search using Linear Search and Binary Search

### Program

```java
package com.hexaware;

public class RetailOrderSearch {

    public static int findLinear(int[] orderIds, int searchId) {

        for (int index = 0; index < orderIds.length; index++) {

            if (orderIds[index] == searchId) {
                return index;
            }
        }

        return -1;
    }

    public static int findBinary(int[] orderIds, int searchId) {

        int start = 0;
        int end = orderIds.length - 1;

        while (start <= end) {

            int middle = start + (end - start) / 2;

            if (orderIds[middle] == searchId) {
                return middle;
            }
            else if (orderIds[middle] < searchId) {
                start = middle + 1;
            }
            else {
                end = middle - 1;
            }
        }

        return -1;
    }

    public static void main(String[] args) {

        int[] orderIds = new int[50000];

        // Generate order IDs
        for (int i = 0; i < orderIds.length; i++) {
            orderIds[i] = i + 1;
        }

        int searchId = 35000;

        int linearPosition = findLinear(orderIds, searchId);

        int binaryPosition = findBinary(orderIds, searchId);

        System.out.println("Total Orders: " + orderIds.length);
        System.out.println("Searching Order ID: " + searchId);

        System.out.println("\nLinear Search");
        System.out.println("Found at index: " + linearPosition);

        System.out.println("\nBinary Search");
        System.out.println("Found at index: " + binaryPosition);
    }
}
```

### Expected Output

```text
Total Orders: 50000
Searching Order ID: 35000

Linear Search
Found at index: 34999

Binary Search
Found at index: 34999
```

### Explanation

I generated 50,000 order IDs and used two searching techniques to find a particular order. Linear search checks the IDs one by one until it finds the required value. Binary search works on the sorted array by repeatedly dividing the search range into two parts. Both methods return the index of the matching order. Binary search is more efficient for large sorted datasets because it reduces the search area in every step.

### Complexity

| Searching Method | Best Case | Average Case | Worst Case | Space |
|---|---|---|---|---|
| Linear Search | O(1) | O(n) | O(n) | O(1) |
| Binary Search | O(1) | O(log n) | O(log n) | O(1) |

**Comparison:** Linear search may examine all 50,000 orders, while binary search requires at most 16 comparisons for this dataset.

