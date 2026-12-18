# Day 2 – Set 2 – Task 4: Longest Consecutive Days Using Sliding Window

## Java Code

```java
public class ClaimSlidingWindow {

    public static void main(String[] args) {

        int[] claims = {
            80, 120, 135, 150, 90,
            110, 125, 140, 155, 95, 130
        };

        int left = 0;
        int maxLength = 0;
        int startDay = -1;
        int endDay = -1;

        for (int right = 0; right < claims.length; right++) {

            if (claims[right] > 100) {

                int currentLength = right - left + 1;

                if (currentLength > maxLength) {
                    maxLength = currentLength;
                    startDay = left + 1;
                    endDay = right + 1;
                }

            } else {
                left = right + 1;
            }
        }

        if (maxLength == 0) {
            System.out.println("No days exceeded 100 claims.");
        } else {
            System.out.println("Longest Consecutive Run: " + maxLength + " days");
            System.out.println("Starting Day: " + startDay);
            System.out.println("Ending Day: " + endDay);
        }
    }
}
```

## Sample Input

Daily claim counts:

| Day | Number of Claims |
|---|---:|
| 1 | 80 |
| 2 | 120 |
| 3 | 135 |
| 4 | 150 |
| 5 | 90 |
| 6 | 110 |
| 7 | 125 |
| 8 | 140 |
| 9 | 155 |
| 10 | 95 |
| 11 | 130 |

## Sample Output

```text
Longest Consecutive Run: 4 days
Starting Day: 6
Ending Day: 9
```

## Explanation

1. The `left` pointer represents the starting position of the current window.
2. The `right` pointer moves through the daily claim counts.
3. If the number of claims is greater than 100, the current window continues.
4. The current window length is calculated using `right - left + 1`.
5. If the number of claims is 100 or less, the current window is reset by moving `left` to the next day.
6. The maximum window length and its starting and ending days are updated whenever a longer window is found.

In this example, Days 6, 7, 8 and 9 have claim counts greater than 100. Therefore, the longest consecutive run is 4 days.

## Complexity Analysis

Let `n` be the number of days.

| Complexity | Value |
|---|---|
| Time Complexity | O(n) |
| Space Complexity | O(1) |

The algorithm visits each day's claim count only once and uses a constant amount of extra space.
