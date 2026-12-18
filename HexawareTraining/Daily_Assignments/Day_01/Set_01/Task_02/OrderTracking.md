# Day 2 – Set 1 – Order Sorting



## 1. Java Program

**File Name:** `OrderSorting.java`

```java
import java.util.Arrays;

public class OrderSorting {

    static int mergeCount = 0;

    // Bubble Sort in descending order
    public static void sortUsingBubble(int[] data, boolean showSteps) {

        int size = data.length;

        for (int i = 0; i < size - 1; i++) {

            for (int j = 0; j < size - i - 1; j++) {

                if (data[j] < data[j + 1]) {

                    int value = data[j];
                    data[j] = data[j + 1];
                    data[j + 1] = value;
                }
            }

            if (showSteps && i < 3) {
                System.out.println("Pass " + (i + 1) + ": "
                        + Arrays.toString(data));
            }
        }
    }

    // Merge Sort
    public static void sortUsingMerge(int[] data, int start,
                                      int end, boolean showSteps) {

        if (start < end) {

            int middle = (start + end) / 2;

            sortUsingMerge(data, start, middle, showSteps);
            sortUsingMerge(data, middle + 1, end, showSteps);

            mergeParts(data, start, middle, end);

            if (showSteps && mergeCount < 3) {

                mergeCount++;

                System.out.println("Merge " + mergeCount + ": "
                        + Arrays.toString(data));
            }
        }
    }

    // Combine two sorted parts
    public static void mergeParts(int[] data, int start,
                                  int middle, int end) {

        int[] result = new int[end - start + 1];

        int left = start;
        int right = middle + 1;
        int index = 0;

        while (left <= middle && right <= end) {

            if (data[left] >= data[right]) {
                result[index++] = data[left++];
            } else {
                result[index++] = data[right++];
            }
        }

        while (left <= middle) {
            result[index++] = data[left++];
        }

        while (right <= end) {
            result[index++] = data[right++];
        }

        for (int i = 0; i < result.length; i++) {
            data[start + i] = result[i];
        }
    }

    // Using Java's built-in sorting method
    public static void sortUsingArrays(int[] data) {

        Arrays.sort(data);

        int first = 0;
        int last = data.length - 1;

        while (first < last) {

            int temp = data[first];
            data[first] = data[last];
            data[last] = temp;

            first++;
            last--;
        }
    }

    // Print the first 10 highest order amounts
    public static void printTopOrders(int[] data) {

        for (int i = 0; i < Math.min(10, data.length); i++) {
            System.out.print(data[i] + " ");
        }

        System.out.println();
    }

    public static void main(String[] args) {

        // Small array to understand sorting steps
        int[] values = {100, 200, 300, 400, 500};

        int[] bubbleTest = values.clone();
        int[] mergeTest = values.clone();

        System.out.println("Original Array: "
                + Arrays.toString(values));

        System.out.println("\nBubble Sort:");
        sortUsingBubble(bubbleTest, true);

        System.out.println("\nMerge Sort:");
        mergeCount = 0;
        sortUsingMerge(mergeTest, 0, mergeTest.length - 1, true);

        // Creating 10,000 order amounts
        int[] orders = new int[10000];

        for (int i = 0; i < orders.length; i++) {
            orders[i] = (i + 1) * 10;
        }

        // Separate copies for each sorting algorithm
        int[] bubbleData = orders.clone();
        int[] mergeData = orders.clone();
        int[] arrayData = orders.clone();

        // Bubble Sort execution time
        long startTime = System.nanoTime();
        sortUsingBubble(bubbleData, false);
        long bubbleTime = System.nanoTime() - startTime;

        // Merge Sort execution time
        startTime = System.nanoTime();
        sortUsingMerge(mergeData, 0, mergeData.length - 1, false);
        long mergeTime = System.nanoTime() - startTime;

        // Built-in Sort execution time
        startTime = System.nanoTime();
        sortUsingArrays(arrayData);
        long arrayTime = System.nanoTime() - startTime;

        System.out.println("\nTotal Orders: " + orders.length);

        System.out.println("\nBubble Sort:");
        printTopOrders(bubbleData);
        System.out.println("Time: " + bubbleTime / 1000000.0 + " ms");

        System.out.println("\nMerge Sort:");
        printTopOrders(mergeData);
        System.out.println("Time: " + mergeTime / 1000000.0 + " ms");

        System.out.println("\nBuilt-in Sort:");
        printTopOrders(arrayData);
        System.out.println("Time: " + arrayTime / 1000000.0 + " ms");

        boolean result = Arrays.equals(bubbleData, mergeData)
                && Arrays.equals(mergeData, arrayData);

        System.out.println("\nAll Results Equal: " + result);
    }
}
```

## 3. Sample Output

```text
Original Array: [100, 200, 300, 400, 500]

Bubble Sort:
Pass 1: [200, 300, 400, 500, 100]
Pass 2: [300, 400, 500, 200, 100]
Pass 3: [400, 500, 300, 200, 100]

Merge Sort:
Merge 1: [200, 100, 300, 400, 500]
Merge 2: [300, 200, 100, 400, 500]
Merge 3: [300, 200, 100, 500, 400]

Total Orders: 10000

Bubble Sort:
100000 99990 99980 99970 99960 99950 99940 99930 99920 99910
Time: <measured time> ms

Merge Sort:
100000 99990 99980 99970 99960 99950 99940 99930 99920 99910
Time: <measured time> ms

Built-in Sort:
100000 99990 99980 99970 99960 99950 99940 99930 99920 99910
Time: <measured time> ms

All Results Equal: true
```

**Note:** Execution time changes depending on the computer and JVM. The actual program displays the measured time.

## 4. Explanation

### Bubble Sort

Bubble Sort compares two neighbouring order amounts. If the left value is smaller than the right value, both values are swapped.

This process continues until the highest order amount comes first.

### Merge Sort

Merge Sort divides the array into smaller parts. Each part is sorted separately and then combined in descending order.

It is more efficient than Bubble Sort when working with large datasets.

### Built-in Sort

Java provides a built-in method called `Arrays.sort()`.

It first arranges the values in ascending order. We then reverse the array to get descending order.

### Execution Time

We use `System.nanoTime()` to calculate how much time each sorting algorithm takes.

The execution time is converted into milliseconds for easier comparison.

### Result Verification

We use `Arrays.equals()` to compare the results of all three sorting algorithms.

If all three arrays contain the same values in the same order, it returns `true`.

## 5. Time and Space Complexity

| Algorithm | Time Complexity | Auxiliary Space |
|---|---|---|
| Bubble Sort | O(n²) | O(1) |
| Merge Sort | O(n log n) | O(n) |
| Built-in Sort | O(n log n) typical | Implementation-dependent |

## 6. Conclusion

Merge Sort performs better than Bubble Sort when handling large datasets because it uses the divide-and-conquer approach.

Descending sorting helps prioritise high-value orders.

All three sorting algorithms are compared using the same 10,000 order records. `Arrays.equals()` verifies that they produce identical results.

## 7. Key Points

- Bubble Sort uses adjacent comparisons and swapping.
- Merge Sort uses the divide-and-conquer technique.
- Built-in Sort uses Java's `Arrays.sort()` method.
- The first three sorting steps are displayed using a small sample array.
- All three algorithms are tested with 10,000 order records.
- Execution time is measured using `System.nanoTime()`.
