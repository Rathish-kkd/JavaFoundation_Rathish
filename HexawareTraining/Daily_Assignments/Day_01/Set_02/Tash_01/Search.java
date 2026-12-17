
// Retail  Banking Transaction Review
package com.hexaware;

import java.util.Scanner;

public class AsignSearch {

    public static int linearSearch(int arr[], int target) {
        int count = 0;

        for (int i = 0; i < arr.length; i++) {
            count++;

            if (arr[i] == target) {
                System.out.println("Linear Search Comparisons: " + count);
                return i;
            }
        }

        System.out.println("Linear Search Comparisons: " + count);
        return -1;
    }

    public static int binarySearch(int arr[], int target) {
        int low = 0;
        int high = arr.length - 1;
        int count = 0;

        while (low <= high) {
            int mid = low + (high - low) / 2;
            count++;

            if (arr[mid] == target) {
                System.out.println("Binary Search Comparisons: " + count);
                return mid;
            }
            else if (target < arr[mid]) {
                high = mid - 1;
            }
            else {
                low = mid + 1;
            }
        }

        System.out.println("Binary Search Comparisons: " + count);
        return -1;
    }

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        int transactions[] = {
            101, 105, 110, 115, 120,
            125, 130, 135, 140, 145
        };

        System.out.println("BANK TRANSACTION SEARCH");
        System.out.print("Enter Transaction ID: ");

        int target = sc.nextInt();

        System.out.println("\n--- Linear Search ---");

        int linearResult = linearSearch(transactions, target);

        if (linearResult != -1) {
            System.out.println("Transaction Found at Index: " + linearResult);
        } else {
            System.out.println("Transaction Not Found");
        }

        System.out.println("\n--- Binary Search ---");

        int binaryResult = binarySearch(transactions, target);

        if (binaryResult != -1) {
            System.out.println("Transaction Found at Index: " + binaryResult);
        } else {
            System.out.println("Transaction Not Found");
        }

        sc.close();
    }
}





//OUTPUT

/*BANK TRANSACTION SEARCH

Enter Transaction ID: 140

--- Linear Search ---
Linear Search Comparisons: 9
Transaction Found at Index: 8

--- Binary Search ---
Binary Search Comparisons: 3
Transaction Found at Index: 8*/
