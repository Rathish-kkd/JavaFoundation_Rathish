//Customer Statement Sorting

package com.hexaware;

class Transaction {
    String id;
    String date;
    double amount;

    Transaction(String id, String date, double amount) {
        this.id = id;
        this.date = date;
        this.amount = amount;
    }
}

public class AsignSort {

    public static void display(Transaction arr[]) {
        for (Transaction t : arr) {
            System.out.println(t.id + " | " + t.date + " | " + t.amount);
        }
    }

    
    public static void insertionSort(Transaction arr[]) {
        for (int i = 1; i < arr.length; i++) {
            Transaction key = arr[i];
            int j = i - 1;

            while (j >= 0 && arr[j].date.compareTo(key.date) > 0) {
                arr[j + 1] = arr[j];
                j--;
            }

            arr[j + 1] = key;
        }
    }

    
    public static void mergeSort(Transaction arr[], int left, int right) {
        if (left < right) {
            int mid = left + (right - left) / 2;

            mergeSort(arr, left, mid);
            mergeSort(arr, mid + 1, right);

            merge(arr, left, mid, right);
        }
    }

    public static void merge(Transaction arr[], int left, int mid, int right) {
        Transaction temp[] = new Transaction[right - left + 1];

        int i = left;
        int j = mid + 1;
        int k = 0;

        while (i <= mid && j <= right) {
            if (arr[i].date.compareTo(arr[j].date) <= 0) {
                temp[k++] = arr[i++];
            } else {
                temp[k++] = arr[j++];
            }
        }

        while (i <= mid) {
            temp[k++] = arr[i++];
        }

        while (j <= right) {
            temp[k++] = arr[j++];
        }

        for (int x = 0; x < temp.length; x++) {
            arr[left + x] = temp[x];
        }
    }

    public static void main(String[] args) {

        Transaction transactions[] = {
            new Transaction("TX103", "2026-12-16 11:00:00", 1500),
            new Transaction("TX101", "2026-12-15 09:00:00", 2000),
            new Transaction("TX102", "2026-12-15 10:30:00", 3000),
            new Transaction("TX104", "2026-12-15 10:30:00", 2500),
            new Transaction("TX105", "2026-12-16 08:00:00", 1000)
        };

        Transaction insertionData[] = transactions.clone();
        Transaction mergeData[] = transactions.clone();

        System.out.println("Original Transactions:");
        display(transactions);

        insertionSort(insertionData);
        System.out.println("\nAfter Insertion Sort:");
        display(insertionData);

        mergeSort(mergeData, 0, mergeData.length - 1);
        System.out.println("\nAfter Merge Sort:");
        display(mergeData);
    }
}




//OUTPUT

/*  Original Transactions:
TX103 | 2026-12-16 11:00:00 | 1500.0
TX101 | 2026-12-15 09:00:00 | 2000.0
TX102 | 2026-12-15 10:30:00 | 3000.0
TX104 | 2026-12-15 10:30:00 | 2500.0
TX105 | 2026-12-16 08:00:00 | 1000.0

After Insertion Sort:
TX101 | 2026-12-15 09:00:00 | 2000.0
TX102 | 2026-12-15 10:30:00 | 3000.0
TX104 | 2026-12-15 10:30:00 | 2500.0
TX105 | 2026-12-16 08:00:00 | 1000.0
TX103 | 2026-12-16 11:00:00 | 1500.0

After Merge Sort:
TX101 | 2026-12-15 09:00:00 | 2000.0
TX102 | 2026-12-15 10:30:00 | 3000.0
TX104 | 2026-12-15 10:30:00 | 2500.0
TX105 | 2026-12-16 08:00:00 | 1000.0
TX103 | 2026-12-16 11:00:00 | 1500.0  */
