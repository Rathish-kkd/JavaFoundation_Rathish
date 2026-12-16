package day01_set3;

import java.util.Random;

public class PatientSearch {

    public static int linearSearch(int arr[], int key) {
    	for (int i = 0; i < arr.length; i++) {
    		if (arr[i] == key) {
                return i;
            }
        }

        return -1;
    }

    public static int binarySearch(int arr[], int key) {

        int low = 0;
        int high = arr.length - 1;

        while (low <= high) {

            int mid = low + (high - low) / 2;

            if (arr[mid] == key) {
                return mid;
            }

            else if (arr[mid] < key) {
                low = mid + 1;
            }

            else {
                high = mid - 1;
            }
        }

        return -1;
    }

    public static void main(String[] args) {

        int n = 20000;
        int searches = 1000;
        int patients[] = new int[n];

        for (int i = 0; i < n; i++) {
            patients[i] = 1001 + i;
        }
        Random random = new Random();

        int searchIDs[] = new int[searches];

        for (int i = 0; i < searches; i++) {

            int index = random.nextInt(n);
            searchIDs[i] = patients[index];
        }

        long start1 = System.nanoTime();
        for (int i = 0; i < searches; i++) {

            linearSearch(patients, searchIDs[i]);
        }
        long end1 = System.nanoTime();
        long linearTime = end1 - start1;

        long start2 = System.nanoTime();

        for (int i = 0; i < searches; i++) {

            binarySearch(patients, searchIDs[i]);
        }

        long end2 = System.nanoTime();

        long binaryTime = end2 - start2;

        System.out.println("===== HOSPITAL PATIENT SEARCH =====");

        System.out.println("Total Patient Records: " + n);

        System.out.println("Total Lookups: " + searches);

        System.out.println("\n===== PERFORMANCE RESULTS =====");

        System.out.println("Linear Search Time: "
                + linearTime + " nanoseconds");

        System.out.println("Binary Search Time: "
                + binaryTime + " nanoseconds");

        System.out.println("\n===== TIME IN MILLISECONDS =====");

        System.out.println("Linear Search: "
                + linearTime / 1000000.0 + " ms");

        System.out.println("Binary Search: "
                + binaryTime / 1000000.0 + " ms");


        System.out.println("\n===== TIME COMPLEXITY =====");

        System.out.println("Linear Search: O(n)");

        System.out.println("Binary Search: O(log n)");

    }
}








/*OUTPUT:

===== HOSPITAL PATIENT SEARCH =====
Total Patient Records: 20000
Total Lookups: 1000

===== PERFORMANCE RESULTS =====
Linear Search Time: 14129800 nanoseconds
Binary Search Time: 657100 nanoseconds

===== TIME IN MILLISECONDS =====
Linear Search: 14.1298 ms
Binary Search: 0.6571 ms

===== TIME COMPLEXITY =====
Linear Search: O(n)
Binary Search: O(log n)*/
