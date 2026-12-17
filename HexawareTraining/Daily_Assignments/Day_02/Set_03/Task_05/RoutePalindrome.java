package com.hexaware;
import java.util.Scanner;

public class RoutePalindrome {

    public static boolean isPalindrome(String route) {

        String[] hubs = route.trim().split("[\\s,;|\\-]+");

        int left = 0;
        int right = hubs.length - 1;

        while (left < right) {

            if (!hubs[left].equalsIgnoreCase(hubs[right])) {
                return false;
            }

            left++;
            right--;
        }

        return true;
    }

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.println("===== DELIVERY ROUTE PALINDROME CHECK =====");

        System.out.println("Enter Delivery Route:");

        String route = sc.nextLine();

        if (isPalindrome(route)) {

            System.out.println("\nRoute: " + route);
            System.out.println("Result: Palindrome");
            System.out.println("The delivery route is the same in reverse.");
        }

        else {

            System.out.println("\nRoute: " + route);
            System.out.println("Result: Not a Palindrome");
            System.out.println("The delivery route is different in reverse.");
        }

        sc.close();
    }
}

/*
Sample Output 1:

===== DELIVERY ROUTE PALINDROME CHECK =====
Enter Delivery Route:
Chennai - MUMBAI - chennai

Route: Chennai - MUMBAI - chennai
Result: Palindrome
The delivery route is the same in reverse.

Sample Output 2:

===== DELIVERY ROUTE PALINDROME CHECK =====
Enter Delivery Route:
Chennai-Bangalore-Mumbai

Route: Chennai-Bangalore-Mumbai
Result: Not a Palindrome
The delivery route is different in reverse.

Explanation:

A palindrome is a sequence that reads the same
forward and backward.

In this program, Two Pointers technique is used
to check whether the delivery route is a palindrome.

First, the split() method separates the route
into individual hub codes using separators.

The left pointer starts from the first hub and
the right pointer starts from the last hub.

Both hub codes are compared using equalsIgnoreCase()
to ignore uppercase and lowercase differences.

If both hub codes match, the left pointer moves
forward and the right pointer moves backward.

If any two hub codes do not match, the route
is not a palindrome.

If all hub codes match, the route is a palindrome.

Time Complexity:

O(n)

Each hub code is compared at most once.

Space Complexity:

O(n)

An additional array is used to store the
separated hub codes.

Conclusion:

Two Pointers efficiently checks whether a
delivery route is a palindrome.

It compares hub codes from both directions
and ignores case and separators.
*/

