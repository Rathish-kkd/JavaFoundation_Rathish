# Day 02 – Set 01 – Task 02

## SKU Lookup using Hash Table and HashMap

### Program

```java
package com.hexaware;

import java.util.HashMap;

class ProductNode {

    int skuId;
    String productName;
    ProductNode next;

    ProductNode(int skuId, String productName) {
        this.skuId = skuId;
        this.productName = productName;
        this.next = null;
    }
}

class ProductHashTable {

    ProductNode[] buckets;

    ProductHashTable(int capacity) {
        buckets = new ProductNode[capacity];
    }

    public int getIndex(int skuId) {
        return skuId % buckets.length;
    }

    public void addProduct(int skuId, String productName) {

        int index = getIndex(skuId);

        ProductNode current = buckets[index];

        while (current != null) {

            if (current.skuId == skuId) {
                current.productName = productName;
                return;
            }

            current = current.next;
        }

        ProductNode newProduct = new ProductNode(skuId, productName);

        newProduct.next = buckets[index];
        buckets[index] = newProduct;
    }

    public String getProduct(int skuId) {

        int index = getIndex(skuId);

        ProductNode current = buckets[index];

        while (current != null) {

            if (current.skuId == skuId) {
                return current.productName;
            }

            current = current.next;
        }

        return null;
    }
}

public class ProductSKUSearch {

    public static void main(String[] args) {

        ProductHashTable demoTable = new ProductHashTable(10);

        demoTable.addProduct(101, "Laptop");
        demoTable.addProduct(111, "Mobile");

        System.out.println("Collision Demonstration:");

        System.out.println("Index of 101: " + demoTable.getIndex(101));
        System.out.println("Index of 111: " + demoTable.getIndex(111));

        System.out.println("SKU 101: " + demoTable.getProduct(101));
        System.out.println("SKU 111: " + demoTable.getProduct(111));

        int totalProducts = 100000;

        ProductHashTable customTable = new ProductHashTable(10000);

        HashMap<Integer, String> productMap = new HashMap<>();

        for (int i = 1; i <= totalProducts; i++) {

            String productName = "Product" + i;

            customTable.addProduct(i, productName);
            productMap.put(i, productName);
        }

        int customCount = 0;
        int mapCount = 0;

        long startTime = System.nanoTime();

        for (int i = 1; i <= totalProducts; i++) {

            if (customTable.getProduct(i) != null) {
                customCount++;
            }
        }

        long customDuration = System.nanoTime() - startTime;

        startTime = System.nanoTime();

        for (int i = 1; i <= totalProducts; i++) {

            if (productMap.get(i) != null) {
                mapCount++;
            }
        }

        long mapDuration = System.nanoTime() - startTime;

        System.out.println("\nPerformance Comparison:");

        System.out.println("Custom Hash Table:");
        System.out.println("SKUs found: " + customCount);
        System.out.println("Time: " + customDuration + " ns");

        System.out.println("\nBuilt-in HashMap:");
        System.out.println("SKUs found: " + mapCount);
        System.out.println("Time: " + mapDuration + " ns");
    }
}
```

### Expected Output

```text
Collision Demonstration:
Index of 101: 1
Index of 111: 1
SKU 101: Laptop
SKU 111: Mobile

Performance Comparison:
Custom Hash Table:
SKUs found: 100000
Time: (varies) ns

Built-in HashMap:
SKUs found: 100000
Time: (varies) ns
```

### Collision Demonstration

Hash Function:

`SKU % Table Size`

- 101 % 10 = 1
- 111 % 10 = 1

Both SKUs are assigned to index 1. Since they have the same index, linked list chaining is used to store both products in the same bucket.

### Explanation

I created a custom hash table using an array and linked lists to store product details based on their SKU numbers. A hash function calculates the bucket index, and chaining is used when multiple SKUs get the same index. I also used Java's built-in HashMap to store and retrieve 100,000 products. Finally, I compared both implementations by measuring their lookup time using System.nanoTime().

### Complexity

| Algorithm | Best Case | Average Case | Worst Case |
|---|---|---|---|
| Custom Hash Table | O(1) | O(1 + n/m) | O(n) |
| HashMap | O(1) | O(1) | O(log n)* |

**Space Complexity:**

- Custom Hash Table: O(n + m)
- HashMap: O(n)

Where:

- n = Number of SKUs
- m = Number of buckets

*Java HashMap can use balanced trees for heavily collided buckets, giving O(log n) lookup in suitable tree-based buckets.*

### Decision Table

| Problem | Data Structure | Reason |
|---|---|---|
| Product SKU lookup | Hash Table | Provides fast key-based access |
| Handling collisions | Linked List | Stores multiple products in the same bucket |
| Managing large product records | HashMap | Provides built-in hashing and automatic resizing |
| Comparing lookup performance | System.nanoTime() | Measures execution time in nanoseconds |
