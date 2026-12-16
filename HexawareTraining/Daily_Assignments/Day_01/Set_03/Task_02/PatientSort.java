
package day01_set3;

import java.util.Random;
import java.util.Arrays;

public class PatientSort {

    
    static class Patient {
        int patientID;
        int urgency;
        int arrivalTime;

        Patient(int patientID, int urgency, int arrivalTime) {
            this.patientID = patientID;
            this.urgency = urgency;
            this.arrivalTime = arrivalTime;
        }
    }
    public static boolean isSorted(Patient arr[]) {

        for (int i = 1; i < arr.length; i++) {

            if (compare(arr[i - 1], arr[i]) > 0) {
                return false;
            }
        }

        return true;
    }

    static long selectionSwaps = 0;
    static long quickSwaps = 0;

    
    public static int compare(Patient a, Patient b) {

        if (a.urgency != b.urgency) {
            return Integer.compare(a.urgency, b.urgency);
        }

        return Integer.compare(a.arrivalTime, b.arrivalTime);
    }

    public static void selectionSort(Patient arr[]) {

        int n = arr.length;

        for (int i = 0; i < n - 1; i++) {

            int minIndex = i;

            for (int j = i + 1; j < n; j++) {

                if (compare(arr[j], arr[minIndex]) < 0) {
                    minIndex = j;
                }
            }

            if (minIndex != i) {

                Patient temp = arr[i];
                arr[i] = arr[minIndex];
                arr[minIndex] = temp;

                selectionSwaps++;
            }
        }
    }

    public static void quickSort(Patient arr[], int low, int high) {

        if (low >= high) {
            return;
        }
        Patient pivot = arr[low + (high - low) / 2];

        int lt = low;
        int i = low;
        int gt = high;

        while (i <= gt) {

            int result = compare(arr[i], pivot);

            if (result < 0) {

                swap(arr, lt, i);
                lt++;
                i++;

            }
            else if (result > 0) {

                swap(arr, i, gt);
                gt--;

            }
            else {

                i++;
            }
        }

        quickSort(arr, low, lt - 1);
        quickSort(arr, gt + 1, high);
    }

    public static void swap(Patient arr[], int i, int j) {

        if (i != j) {

            Patient temp = arr[i];
            arr[i] = arr[j];
            arr[j] = temp;

            quickSwaps++;
        }
    }

    public static void display(Patient arr[], int count) {

        System.out.println("Patient ID\tUrgency\tArrival Time");

        for (int i = 0; i < count && i < arr.length; i++) {

            int hours = arr[i].arrivalTime / 60;
            int minutes = arr[i].arrivalTime % 60;

            System.out.printf("%d\t\t%d\t%02d:%02d%n",
                    arr[i].patientID,
                    arr[i].urgency,
                    hours,
                    minutes);
        }
    }

    public static void main(String[] args) {

        int n = 20000;

        Patient patients[] = new Patient[n];

        Random random = new Random();

        for (int i = 0; i < n; i++) {

            int patientID = 1001 + i;

            int urgency = random.nextInt(5) + 1;

            int arrivalTime = random.nextInt(1440);

            patients[i] = new Patient(
                    patientID, urgency, arrivalTime);
        }

        Patient selectionData[] = Arrays.copyOf(patients, n);

        Patient quickData[] = Arrays.copyOf(patients, n);

        long start1 = System.nanoTime();

        selectionSort(selectionData);

        long end1 = System.nanoTime();

        long selectionTime = end1 - start1;

        long start2 = System.nanoTime();

        quickSort(quickData, 0, n - 1);

        long end2 = System.nanoTime();

        long quickTime = end2 - start2;

        System.out.println(" HOSPITAL APPOINTMENT SORTING ");

        System.out.println("Total Patient Records: " + n);

        System.out.println("\n SELECTION SORT ");

        System.out.println("Number of Swaps: " + selectionSwaps);

        System.out.println("Execution Time: " +
                selectionTime + " nanoseconds");

        System.out.println("Execution Time: " +
                selectionTime / 1000000.0 + " ms");

        System.out.println("\n  QUICK SORT   ");

        System.out.println("Number of Swaps: " + quickSwaps);

        System.out.println("Execution Time: " +
                quickTime + " nanoseconds");

        System.out.println("Execution Time: " +
                quickTime / 1000000.0 + " ms");

        System.out.println("\n  TIME COMPLEXITY  ");

        System.out.println("Selection Sort: O(n^2)");

        System.out.println("Quick Sort: O(n log n) average");

        System.out.println("\n   FIRST 10 SORTED APPOINTMENTS ");

        display(selectionData, 10);

        
        System.out.println("\n  SORTING VALIDATION  ");

System.out.println("Selection Sort Correct: "
        + isSorted(selectionData));

System.out.println("Quick Sort Correct: "
        + isSorted(quickData));
    }
}






/*OUTPUT

   HOSPITAL APPOINTMENT SORTING 
Total Patient Records: 20000

 SELECTION SORT 
Number of Swaps: 19990
Execution Time: 569469900 nanoseconds
Execution Time: 569.4699 ms

  QUICK SORT   
Number of Swaps: 252583
Execution Time: 14190000 nanoseconds
Execution Time: 14.19 ms

  TIME COMPLEXITY  
Selection Sort: O(n^2)
Quick Sort: O(n log n) average

   FIRST 10 SORTED APPOINTMENTS 
Patient ID	Urgency	Arrival Time
3173		1	00:00
2138		1	00:01
2237		1	00:01
13831		1	00:01
2679		1	00:02
9102		1	00:02
18782		1	00:02
3130		1	00:03
7056		1	00:03
11548		1	00:03

  SORTING VALIDATION  
Selection Sort Correct: true
Quick Sort Correct: true */
