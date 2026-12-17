package com.hexaware;


import com.hexaware.HubBST.Node;

public class HubBST {

    
    static class Node {

        int data;
        Node left;
        Node right;

        Node(int data) {
            this.data = data;
            left = null;
            right = null;
        }
    }

    static Node root = null;
    public static Node insert(Node root, int data) {

        if (root == null) {
            return new Node(data);
        }

        if (data < root.data) {
            root.left = insert(root.left, data);
        }

        else if (data > root.data) {
            root.right = insert(root.right, data);
        }

        return root;
    }

    // Search for a hub code
    public static boolean search(Node root, int key) {

        if (root == null) {
            return false;
        }

        if (root.data == key) {
            return true;
        }

        if (key < root.data) {
            return search(root.left, key);
        }

        else {
            return search(root.right, key);
        }
    }

    public static int height(Node root) {

        if (root == null) {
            return -1;
        }

        int leftHeight = height(root.left);
        int rightHeight = height(root.right);

        return 1 + Math.max(leftHeight, rightHeight);
    }

    public static void main(String[] args) {

        int[] hubs = {50, 30, 70, 20, 40, 60, 80};

        
        for (int i = 0; i < hubs.length; i++) {
            root = insert(root, hubs[i]);
        }

        int target = 60;

        System.out.println("===== LOGISTICS HUB BST =====");

        System.out.println("Total Hubs: " + hubs.length);

        System.out.println("\nInserted Hub Codes:");

        for (int i = 0; i < hubs.length; i++) {
            System.out.print(hubs[i] + " ");
        }

      
        System.out.println("\n\nSearching Hub Code: " + target);

        if (search(root, target)) {
            System.out.println("Hub Code Found");
        }

        else {
            System.out.println("Hub Code Not Found");
        }

        
        System.out.println("\nBST Height: " + height(root));

        System.out.println("Total Levels: " + (height(root) + 1));

       
        Node sortedRoot = null;

        int[] sortedHubs = {10, 20, 30, 40, 50};

        for (int i = 0; i < sortedHubs.length; i++) {
            sortedRoot = insert(sortedRoot, sortedHubs[i]);
        }

        System.out.println("\n===== SORTED INPUT =====");

        System.out.println("Sorted Hub Codes: ");

        for (int i = 0; i < sortedHubs.length; i++) {
            System.out.print(sortedHubs[i] + " ");
        }

        System.out.println("\nHeight of Sorted BST: " + height(sortedRoot));

        System.out.println("Total Levels: " + (height(sortedRoot) + 1));
    }
}

/*
Sample Output:

===== LOGISTICS HUB BST =====
Total Hubs: 7

Inserted Hub Codes:
50 30 70 20 40 60 80

Searching Hub Code: 60
Hub Code Found

BST Height: 2
Total Levels: 3

===== SORTED INPUT =====
Sorted Hub Codes:
10 20 30 40 50
Height of Sorted BST: 4
Total Levels: 5

Explanation:

A Binary Search Tree is a data structure where
smaller values are stored on the left side and
greater values are stored on the right side.

Insertion:
The insert() method places each hub code in its
correct position by comparing it with the root node.

Searching:
The search() method compares the target hub code
with the current node and moves either left or right
until the value is found.

Height:
The height() method calculates the longest path
from the root node to a leaf node.

Effect of Sorted Input:
When sorted values are inserted into a BST, every
new value is added to the right side.

This creates a skewed tree, which behaves like
a linked list and reduces searching efficiency.

Time Complexity:

Insertion:
Average Case: O(log n)
Worst Case: O(n)

Searching:
Average Case: O(log n)
Worst Case: O(n)

Height Calculation: O(n)

Space Complexity:
O(h) for recursive operations, where h is
the height of the tree.

Conclusion:

BST is useful for storing and searching hub codes.
It provides efficient searching when the tree is
reasonably balanced. Sorted input creates a skewed
tree and reduces its performance.
*/
