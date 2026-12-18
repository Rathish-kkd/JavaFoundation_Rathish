# Day 2 – Set 2 – Task 5: Merge Two Sorted Claim Lists Using Two Pointers

## Java Code

```java
import java.util.Arrays;

public class MergeClaims {

    public static void main(String[] args) {

        int[] office1 = {101, 103, 105, 108};
        int[] office2 = {102, 104, 106, 107};

        int n = office1.length;
        int m = office2.length;

        int[] merged = new int[n + m];

        int i = 0;
        int j = 0;
        int k = 0;

        while (i < n && j < m) {

            if (office1[i] < office2[j]) {
                merged[k] = office1[i];
                i++;
            } else {
                merged[k] = office2[j];
                j++;
            }

            k++;
        }

        while (i < n) {
            merged[k] = office1[i];
            i++;
            k++;
        }

        while (j < m) {
            merged[k] = office2[j];
            j++;
            k++;
        }

        System.out.println("Regional Office 1: " + Arrays.toString(office1));
        System.out.println("Regional Office 2: " + Arrays.toString(office2));
        System.out.println("Merged Claim List: " + Arrays.toString(merged));
    }
}
```

## Sample Input

```text
Regional Office 1: [101, 103, 105, 108]
Regional Office 2: [102, 104, 106, 107]
```

## Sample Output

```text
Regional Office 1: [101, 103, 105, 108]
Regional Office 2: [102, 104, 106, 107]
Merged Claim List: [101, 102, 103, 104, 105, 106, 107, 108]
```

## Explanation

1. Two sorted arrays represent claim IDs from two regional offices.
2. Pointer `i` tracks the first office's array.
3. Pointer `j` tracks the second office's array.
4. Pointer `k` tracks the position in the merged array.
5. Compare the elements at `i` and `j`.
6. Insert the smaller element into the merged array and move its pointer.
7. Continue until one array is completely processed.
8. Copy the remaining elements from the other array.

The two-pointer approach merges both sorted lists directly without performing another sorting operation.

## Complexity Analysis

Let `n` and `m` be the sizes of the two claim lists.

| Complexity | Value |
|---|---|
| Time Complexity | O(n + m) |
| Space Complexity | O(n + m) |

Each element is visited and copied exactly once.
