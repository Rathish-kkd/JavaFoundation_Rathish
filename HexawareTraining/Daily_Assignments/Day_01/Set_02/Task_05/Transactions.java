//Find Highest and Lowest Transaction Amount


package com.hexaware;

public class MinMaxTransactions {

    
    public static int[] findMinMax(int arr[], int low, int high) {

        if (low == high) {
            return new int[]{arr[low], arr[low]};
        }

        if (high == low + 1) {
            if (arr[low] < arr[high]) {
                return new int[]{arr[low], arr[high]};
            } else {
                return new int[]{arr[high], arr[low]};
            }
        }

        int mid = low + (high - low) / 2;

        int left[] = findMinMax(arr, low, mid);
        int right[] = findMinMax(arr, mid + 1, high);

        int min = Math.min(left[0], right[0]);
        int max = Math.max(left[1], right[1]);

        return new int[]{min, max};
    }


    public static void bruteForce(int arr[]) {

        int min = arr[0];
        int max = arr[0];

        for (int i = 1; i < arr.length; i++) {

            if (arr[i] < min) {
                min = arr[i];
            }

            if (arr[i] > max) {
                max = arr[i];
            }
        }

        System.out.println("Brute Force:");
        System.out.println("Lowest Amount: " + min);
        System.out.println("Highest Amount: " + max);
    }

    public static void main(String[] args) {

        int transactions[] = {4500, 1200, 7800, 2500, 900, 6100};

        System.out.println("Transaction Amounts:");

        for (int amount : transactions) {
            System.out.print(amount + " ");
        }

        int result[] = findMinMax(
            transactions, 0, transactions.length - 1
        );

        System.out.println("\n\nDivide and Conquer:");
        System.out.println("Lowest Amount: " + result[0]);
        System.out.println("Highest Amount: " + result[1]);

        System.out.println();

        bruteForce(transactions);
    }
}


/* OUTPUT



  Transaction Amounts:
4500 1200 7800 2500 900 6100

Divide and Conquer:
Lowest Amount: 900
Highest Amount: 7800

Brute Force:
Lowest Amount: 900
Highest Amount: 7800


  
Explanation
In this program, I used two methods to find the highest and lowest transaction amounts.

In Divide and Conquer, the array is divided into smaller parts. Each part finds its minimum and maximum values. Finally, the results are combined to get the overall minimum and maximum.

In Brute Force, each transaction amount is checked one by one to find the lowest and highest values.

Both methods give the same result.

Time and Space Complexity
Method	Time Complexity	Auxiliary Space
Divide and Conquer	O(n)	O(log n)
Brute Force	O(n)	O(1) 


Comparison
Divide and Conquer divides the array into smaller parts and combines their results. It can reduce the number of comparisons to approximately 3n/2 for an even number of elements.

Brute Force scans every element and compares it with the current minimum and maximum values. It is simple but may require up to 2(n-1) comparisons.  */
