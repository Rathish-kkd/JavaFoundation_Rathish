# Day 2 – Set 2 – Task 1: Binary Search Tree for Insurance Claims

## 1. Problem Description

An insurance company needs to store and search claim IDs efficiently.

In this task, we use a Binary Search Tree (BST) to manage insurance claim records.

The program performs the following operations:

1. Insert claim IDs into the tree.
2. Search for a particular claim ID.
3. Display claim IDs using Inorder Traversal.
4. Display claim IDs using Preorder Traversal.
5. Display claim IDs using Postorder Traversal.

## 2. Java Code

**File Name:** `ClaimBST.java`

```java
class Node {

    int claimNumber;
    Node left, right;

    Node(int value) {
        claimNumber = value;
        left = null;
        right = null;
    }
}

public class ClaimBST {

    Node root;

    // Insert a claim ID into the tree
    Node addClaim(Node current, int value) {

        if (current == null) {
            return new Node(value);
        }

        if (value < current.claimNumber) {
            current.left = addClaim(current.left, value);
        }
        else if (value > current.claimNumber) {
            current.right = addClaim(current.right, value);
        }

        return current;
    }

    // Search for a claim ID
    boolean findClaim(Node current, int target) {

        if (current == null) {
            return false;
        }

        if (current.claimNumber == target) {
            return true;
        }

        if (target < current.claimNumber) {
            return findClaim(current.left, target);
        }

        return findClaim(current.right, target);
    }

    // Left, Root, Right
    void displayInorder(Node current) {

        if (current != null) {
            displayInorder(current.left);
            System.out.print(current.claimNumber + " ");
            displayInorder(current.right);
        }
    }

    // Root, Left, Right
    void displayPreorder(Node current) {

        if (current != null) {
            System.out.print(current.claimNumber + " ");
            displayPreorder(current.left);
            displayPreorder(current.right);
        }
    }

    // Left, Right, Root
    void displayPostorder(Node current) {

        if (current != null) {
            displayPostorder(current.left);
            displayPostorder(current.right);
            System.out.print(current.claimNumber + " ");
        }
    }

    public static void main(String[] args) {

        ClaimBST claims = new ClaimBST();

        // Sample insurance claim IDs
        int[] claimList = {50, 30, 70, 20, 40, 60, 80};

        // Insert all claim IDs
        for (int number : claimList) {
            claims.root = claims.addClaim(claims.root, number);
        }

        System.out.print("Inorder Traversal: ");
        claims.displayInorder(claims.root);

        System.out.print("\nPreorder Traversal: ");
        claims.displayPreorder(claims.root);

        System.out.print("\nPostorder Traversal: ");
        claims.displayPostorder(claims.root);

        // Search for a particular claim
        int searchNumber = 60;

        System.out.println("\n\nSearching Claim ID: " + searchNumber);

        if (claims.findClaim(claims.root, searchNumber)) {
            System.out.println("Claim ID Found");
        }
        else {
            System.out.println("Claim ID Not Found");
        }
    }
}
```

## 3. Sample Output

```text
Inorder Traversal: 20 30 40 50 60 70 80
Preorder Traversal: 50 30 20 40 70 60 80
Postorder Traversal: 20 40 30 60 80 70 50

Searching Claim ID: 60
Claim ID Found
```

## 4. Explanation

### 1. Insertion

We insert claim IDs into the Binary Search Tree.

- If the current node is empty, a new node is created.
- If the new claim ID is smaller than the current node, it is inserted on the left side.
- If it is greater, it is inserted on the right side.
- Duplicate claim IDs are ignored.

### 2. Searching

To find a particular claim ID:

- First, compare the search value with the current node.
- If both values are equal, the claim is found.
- If the search value is smaller, move to the left side.
- Otherwise, move to the right side.
- If the node becomes null, the claim ID does not exist.

### 3. Tree Traversals

A tree can be visited in three different ways.

| Traversal | Visiting Order |
|---|---|
| Inorder | Left → Root → Right |
| Preorder | Root → Left → Right |
| Postorder | Left → Right → Root |

**Inorder:** Visits the left subtree first, then the root and finally the right subtree. It displays claim IDs in ascending order.

**Preorder:** Visits the root first, followed by the left and right subtrees.

**Postorder:** Visits the left and right subtrees first and visits the root at the end.

## 5. Complexity Analysis

Let `n` represent the total number of claim IDs and `h` represent the height of the tree.

| Operation | Average Case | Worst Case |
|---|---|---|
| Insertion | O(log n) | O(n) |
| Searching | O(log n) | O(n) |
| Inorder Traversal | O(n) | O(n) |
| Preorder Traversal | O(n) | O(n) |
| Postorder Traversal | O(n) | O(n) |

**Space Complexity:** O(h) for recursive operations. In the worst case, it becomes O(n).

## 6. Conclusion

A Binary Search Tree helps store and search insurance claim IDs based on their values.

It makes searching faster when the tree is reasonably balanced.

Inorder traversal displays the claim IDs in ascending order, while Preorder and Postorder provide different ways of visiting the tree nodes.
