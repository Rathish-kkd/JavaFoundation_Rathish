package com.hexaware;
public class DeliveryWindow {

    public static void main(String[] args) {

        
        int[] parcels = {10, 20, 30, 40, 50, 60, 70};

        int windowSize = 4;

        
        int windowSum = 0;

        for (int i = 0; i < windowSize; i++) {
            windowSum = windowSum + parcels[i];
        }

        int maxSum = windowSum;
        int startIndex = 0;

        for (int i = windowSize; i < parcels.length; i++) {

            windowSum = windowSum - parcels[i - windowSize] + parcels[i];

            if (windowSum > maxSum) {

                maxSum = windowSum;
                startIndex = i - windowSize + 1;
            }
        }

        double maxAverage = (double) maxSum / windowSize;

        System.out.println("===== DELIVERY WINDOW ANALYSIS =====");

        System.out.println("\nHourly Parcel Counts:");

        for (int i = 0; i < parcels.length; i++) {
            System.out.print(parcels[i] + " ");
        }

        System.out.println("\n\nWindow Size: " + windowSize + " Hours");

        System.out.println("\nHighest Parcel Window:");

        for (int i = startIndex; i < startIndex + windowSize; i++) {
            System.out.print(parcels[i] + " ");
        }

        System.out.println("\nStarting Hour: " + (startIndex + 1));
        System.out.println("Ending Hour: " + (startIndex + windowSize));

        System.out.println("Maximum Parcel Count: " + maxSum);

        System.out.println("Highest Average: " + maxAverage);
    }
}

/*
Sample Output:

===== DELIVERY WINDOW ANALYSIS =====

Hourly Parcel Counts:
10 20 30 40 50 60 70

Window Size: 4 Hours

Highest Parcel Window:
40 50 60 70

Starting Hour: 4
Ending Hour: 7
Maximum Parcel Count: 220
Highest Average: 55.0

Explanation:

Sliding Window is an algorithm used to find
results for consecutive elements in an array.

In this program, we need to find the 4-hour
window with the highest average parcel count.

First, the program calculates the sum of the
first four hours.

Then the window moves one position at a time.

For every movement:
1. Remove the previous first element.
2. Add the next element.
3. Compare the new sum with the maximum sum.

If the new sum is greater, update the maximum
sum and its starting position.

Finally, divide the maximum sum by 4 to get
the highest average.

Time Complexity:

O(n)

Each array element is processed only once
after calculating the initial window sum.

Space Complexity:

O(1)

Only a fixed number of variables are used.
No additional array is required.

Conclusion:

Sliding Window efficiently finds the highest
average parcel count in a consecutive
4-hour period.

It avoids repeatedly calculating the sum
of every window and improves performance.
*/
