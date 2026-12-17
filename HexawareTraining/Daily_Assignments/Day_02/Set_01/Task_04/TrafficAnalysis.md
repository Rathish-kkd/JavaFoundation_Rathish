# Day 02 – Set 01 – Task 04

## Traffic Analysis using Sliding Window

### Program

```java
package com.hexaware;

public class TrafficAnalysis {

    public static void main(String[] args) {

        int[] trafficData = new int[1440];

        // Initialize traffic for 24 hours
        for (int i = 0; i < trafficData.length; i++) {
            trafficData[i] = 50;
        }

        // Higher traffic between 10 AM and 1 PM
        for (int i = 600; i < 780; i++) {
            trafficData[i] = 200;
        }

        int windowSize = 180;
        int currentTotal = 0;

        // Calculate requests in the first window
        for (int i = 0; i < windowSize; i++) {
            currentTotal += trafficData[i];
        }

        int highestTotal = currentTotal;
        int peakStart = 0;

        // Slide the window through the remaining data
        for (int i = windowSize; i < trafficData.length; i++) {

            currentTotal += trafficData[i];
            currentTotal -= trafficData[i - windowSize];

            if (currentTotal > highestTotal) {
                highestTotal = currentTotal;
                peakStart = i - windowSize + 1;
            }
        }

        int peakEnd = peakStart + windowSize;

        System.out.printf("Start Time: %02d:%02d%n",
                peakStart / 60, peakStart % 60);

        System.out.printf("End Time: %02d:%02d%n",
                peakEnd / 60, peakEnd % 60);

        System.out.println("Total Requests: " + highestTotal);
    }
}
```

### Expected Output

```text
Start Time: 10:00
End Time: 13:00
Total Requests: 36000
```

### Explanation

I used the Sliding Window technique to find the highest traffic within a continuous 180-minute period. First, I calculated the total requests for the initial window. Then I moved the window forward by adding the new value and removing the previous value. Whenever a higher total was found, I updated the maximum request count and its starting time. This helps identify the peak traffic period without calculating the sum again for every window.

### Complexity

| Operation | Time Complexity |
|---|---|
| Initial window calculation | O(k) |
| Sliding window calculation | O(n - k) |
| Finding peak traffic | O(n) |

**Overall Time Complexity:** O(n)

**Auxiliary Space Complexity:** O(1)

The traffic array uses O(n) storage, while the sliding window calculation requires only constant extra space.

### Decision Table

| Problem | Technique | Reason |
|---|---|---|
| Analyzing hourly traffic | Array | Stores requests for every minute |
| Finding peak 180-minute period | Sliding Window | Calculates continuous window totals efficiently |
| Updating request total | Addition and Subtraction | Avoids recalculating the complete window |
| Finding maximum traffic | Maximum comparison | Identifies the period with the highest requests |
