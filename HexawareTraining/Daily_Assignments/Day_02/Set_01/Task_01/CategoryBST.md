# Day 02 – Set 01 – Task 01

## Product Category BST

### Program
```java

package com.hexaware;

class CategoryNode {

    String name;
    CategoryNode leftChild;
    CategoryNode rightChild;

    CategoryNode(String name) {
        this.name = name;
        leftChild = null;
        rightChild = null;
    }
}

public class ProductCategoryTree {

    public static CategoryNode addCategory(CategoryNode root, String name) {

        if (root == null) {
            return new CategoryNode(name);
        }

        if (name.compareTo(root.name) < 0) {
            root.leftChild = addCategory(root.leftChild, name);
        }
        else if (name.compareTo(root.name) > 0) {
            root.rightChild = addCategory(root.rightChild, name);
        }

        return root;
    }

    public static boolean findCategory(CategoryNode root, String target) {

        if (root == null) {
            return false;
        }

        if (root.name.equals(target)) {
            return true;
        }

        if (target.compareTo(root.name) < 0) {
            return findCategory(root.leftChild, target);
        }

        return findCategory(root.rightChild, target);
    }

    public static void displayInorder(CategoryNode root) {

        if (root != null) {
            displayInorder(root.leftChild);
            System.out.print(root.name + " ");
            displayInorder(root.rightChild);
        }
    }

    public static void displayPreorder(CategoryNode root) {

        if (root != null) {
            System.out.print(root.name + " ");
            displayPreorder(root.leftChild);
            displayPreorder(root.rightChild);
        }
    }

    public static void displayPostorder(CategoryNode root) {

        if (root != null) {
            displayPostorder(root.leftChild);
            displayPostorder(root.rightChild);
            System.out.print(root.name + " ");
        }
    }

    public static void main(String[] args) {

        CategoryNode root = null;

        String[] productCategories = {
            "Home", "Electronics", "Shoes",
            "Books", "Furniture", "Mobiles",
            "Toys", "Beauty", "Clothing",
            "Fitness", "Grocery", "Kitchen",
            "Sports", "Stationery", "Watches"
        };

        for (String category : productCategories) {
            root = addCategory(root, category);
        }

        System.out.println("Inorder Traversal:");
        displayInorder(root);

        System.out.println("\n\nPreorder Traversal:");
        displayPreorder(root);

        System.out.println("\n\nPostorder Traversal:");
        displayPostorder(root);

        System.out.println("\n\nSearch Results:");

        System.out.println("Mobiles: " + findCategory(root, "Mobiles"));
        System.out.println("Laptops: " + findCategory(root, "Laptops"));
    }
}
```

### Expected Output

```text
Inorder Traversal:
Beauty Books Clothing Electronics Fitness Furniture Grocery Home Kitchen Mobiles Shoes Sports Stationery Toys Watches

Preorder Traversal:
Home Electronics Books Beauty Clothing Furniture Fitness Grocery Shoes Mobiles Kitchen Toys Sports Stationery Watches

Postorder Traversal:
Beauty Clothing Books Fitness Grocery Furniture Electronics Kitchen Mobiles Stationery Sports Watches Toys Shoes Home

Search Results:
Mobiles: true
Laptops: false
```

### Explanation

I used a Binary Search Tree to organize product categories. Each category is inserted based on alphabetical order, where smaller names are placed on the left side and larger names on the right side. Different tree traversal methods are used to display the categories in different orders. Searching is also performed to check whether a particular category exists in the tree.

### Complexity

| Operation | Best Case | Average Case | Worst Case |
|---|---|---|---|
| Insertion | O(1) | O(log n) | O(n) |
| Searching | O(1) | O(log n) | O(n) |
| Traversal | O(n) | O(n) | O(n) |

**Space Complexity:** O(n) for storing the tree nodes. Recursive operations also use stack space depending on tree height.

### Decision Table

| Problem | Data Structure | Reason |
|---|---|---|
| Organizing product categories | Binary Search Tree | Maintains alphabetical order |
| Finding a category | BST Search | Avoids checking every category in a balanced tree |
| Displaying sorted categories | Inorder Traversal | Visits categories in alphabetical order |
| Displaying different tree orders | Tree Traversal | Supports inorder, preorder and postorder display |
