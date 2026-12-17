# Day 02 – Set 01 – Task 05

## Gift Card Pair Search using Two Pointers

### Program

```java
package com.hexaware;

public class GiftCardPairSearch {

    public static void main(String[] args) {

        int[] giftCards = {150, 250, 350, 450, 550, 650, 750};
        int targetAmount = 900;

        int start = 0;
        int end = giftCards.length - 1;

        boolean pairExists = false;

        while (start < end) {

            int currentSum = giftCards[start] + giftCards[end];

            if (currentSum == targetAmount) {

                System.out.println(giftCards[start] + " + "
                        + giftCards[end] + " = " + targetAmount);

                pairExists = true;

                start++;
                end--;
            }
            else if (currentSum < targetAmount) {
                start++;
            }
            else {
                end--;
            }
        }

        if (!pairExists) {
            System.out.println("No matching pairs found");
        }
    }
}
```

### Expected Output

```text
150 + 750 = 900
250 + 650 = 900
350 + 550 = 900
```

### Explanation

I used the Two Pointers technique to find two gift card values whose sum matches the target amount. One pointer starts from the beginning of the sorted array, while the other starts from the end. If their sum is smaller than the target, the starting pointer moves forward. If the sum is greater, the ending pointer moves backward. When a matching pair is found, both pointers are moved to search for the next pair.

### Complexity

| Operation | Time Complexity |
|---|---|
| Initializing pointers | O(1) |
| Searching for matching pairs | O(n) |
| Printing matching pairs | O(n) |

**Overall Time Complexity:** O(n)

**Auxiliary Space Complexity:** O(1)

### Decision Table

| Problem | Technique | Reason |
|---|---|---|
| Storing gift card values | Array | Stores values in sorted order |
| Finding two matching values | Two Pointers | Checks pairs efficiently |
| Handling smaller sums | Move left pointer | Increases the sum |
| Handling larger sums | Move right pointer | Decreases the sum |
| Finding all matching pairs | Pointer movement | Continues searching without extra storage |
