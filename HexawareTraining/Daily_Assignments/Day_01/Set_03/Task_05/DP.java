
package day01_set3;

import java.util.Scanner;
import java.util.Arrays;

class Appointment {

    int start;
    int end;

    Appointment(int start, int end) {
        this.start = start;
        this.end = end;
    }
}

public class AppointmentScheduling {

    // Find the last compatible appointment
    public static int findPrevious(Appointment a[], int index) {

        for (int j = index - 1; j >= 0; j--) {

            if (a[j].end <= a[index].start) {
                return j;
            }
        }

        return -1;
    }

    // Dynamic Programming approach
    public static int dynamicProgramming(Appointment a[], int n) {

        int dp[] = new int[n];

        dp[0] = 1;

        for (int i = 1; i < n; i++) {

            int include = 1;

            int previous = findPrevious(a, i);

            if (previous != -1) {
                include = 1 + dp[previous];
            }

            int exclude = dp[i - 1];

            dp[i] = Math.max(include, exclude);
        }

        return dp[n - 1];
    }

    // Greedy approach
    public static int greedy(Appointment a[], int n) {

        int count = 0;
        int lastEnd = -1;

        for (int i = 0; i < n; i++) {

            if (a[i].start >= lastEnd) {

                count++;
                lastEnd = a[i].end;
            }
        }

        return count;
    }

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.println("Enter number of appointments:");
        int n = sc.nextInt();

        Appointment a[] = new Appointment[n];

        for (int i = 0; i < n; i++) {

            System.out.println("Enter start and end time of appointment " + (i + 1));

            int start = sc.nextInt();
            int end = sc.nextInt();

            a[i] = new Appointment(start, end);
        }

        // Sort appointments based on ending time
        Arrays.sort(a, (x, y) -> Integer.compare(x.end, y.end));

        System.out.println("\nAppointments after sorting:");

        for (int i = 0; i < n; i++) {
            System.out.println(a[i].start + " - " + a[i].end);
        }

        int dpResult = dynamicProgramming(a, n);

        int greedyResult = greedy(a, n);

        System.out.println("\n===== RESULTS =====");

        System.out.println("Maximum appointments using DP: " + dpResult);

        System.out.println("Maximum appointments using Greedy: " + greedyResult);

        if (dpResult == greedyResult) {
            System.out.println("Both approaches give the same result.");
        } else {
            System.out.println("Results are different.");
        }

        sc.close();
    }
}



 /* OUTPUT
    Enter number of appointments:
3
Enter start and end time of appointment 1
10 11
Enter start and end time of appointment 2
11 11
Enter start and end time of appointment 3
12 11

Appointments after sorting:
10 - 11
11 - 11
12 - 11

===== RESULTS =====
Maximum appointments using DP: 3
Maximum appointments using Greedy: 3
Both approaches give the same result. */
