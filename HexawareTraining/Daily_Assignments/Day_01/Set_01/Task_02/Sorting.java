import java.util.Arrays;

public class OrderSorting {

    // Bubble Sort
    public static void bubbleSort(int[] arr) {

        int n = arr.length;

        for (int i = 0; i < n - 1; i++) {
            for (int j = 0; j < n - 1 - i; j++) {

                if (arr[j] < arr[j + 1]) {

                    int temp = arr[j];
                    arr[j] = arr[j + 1];
                    arr[j + 1] = temp;
                }
            }
        }
    }

    // Merge Sort
    public static void mergeSort(int[] arr, int low, int high) {

        if (low < high) {

            int mid = (low + high) / 2;

            mergeSort(arr, low, mid);
            mergeSort(arr, mid + 1, high);

            merge(arr, low, mid, high);
        }
    }

    public static void merge(int[] arr, int low, int mid, int high) {

        int[] temp = new int[high - low + 1];

        int i = low;
        int j = mid + 1;
        int k = 0;

        while (i <= mid && j <= high) {

            if (arr[i] >= arr[j]) {
                temp[k] = arr[i];
                i++;
            } else {
                temp[k] = arr[j];
                j++;
            }

            k++;
        }

        while (i <= mid) {
            temp[k] = arr[i];
            i++;
            k++;
        }

        while (j <= high) {
            temp[k] = arr[j];
            j++;
            k++;
        }

        for (int x = 0; x < temp.length; x++) {
            arr[low + x] = temp[x];
        }
    }

    // Built-in Sort
    public static void builtInSort(int[] arr) {

        Arrays.sort(arr);

        // Reverse the array
        int low = 0;
        int high = arr.length - 1;

        while (low < high) {

            int temp = arr[low];
            arr[low] = arr[high];
            arr[high] = temp;

            low++;
            high--;
        }
    }

    // Display first 10 amounts
    public static void display(int[] arr) {

        for (int i = 0; i < 10; i++) {
            System.out.print(arr[i] + " ");
        }

        System.out.println();
    }

    public static void main(String[] args) {

        int[] orders = new int[100];

        int[] bubbleArray = new int[100];
        int[] mergeArray = new int[100];
        int[] builtInArray = new int[100];

        // Generate and copy 100 order amounts
        for (int i = 0; i < 100; i++) {

            orders[i] = (i + 1) * 10;

            bubbleArray[i] = orders[i];
            mergeArray[i] = orders[i];
            builtInArray[i] = orders[i];
        }

        bubbleSort(bubbleArray);
        mergeSort(mergeArray, 0, 99);
        builtInSort(builtInArray);

        System.out.println("Total Orders: " + orders.length);

        System.out.println("\nBubble Sort:");
        display(bubbleArray);

        System.out.println("\nMerge Sort:");
        display(mergeArray);

        System.out.println("\nBuilt-in Sort:");
        display(builtInArray);
    }
}

/*
Output:

Total Orders: 100

Bubble Sort:
1000 990 980 970 960 950 940 930 920 910

Merge Sort:
1000 990 980 970 960 950 940 930 920 910

Built-in Sort:
1000 990 980 970 960 950 940 930 920 910

Explanation:

Bubble Sort:
Compares and swaps adjacent elements.
Time: O(n^2), Space: O(1).

Merge Sort:
Divides, sorts and merges smaller arrays.
Time: O(n log n), Space: O(n).

Built-in Sort:
Uses Arrays.sort() followed by array reversal.
Typical Time: O(n log n).

Conclusion:
Merge sort scales better than bubble sort.
Descending sorting prioritizes high-value orders.
All three algorithms produce the same sorted amounts.
*/
