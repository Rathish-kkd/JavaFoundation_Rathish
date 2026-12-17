# Day 02 – Set 01 – Task 03

## Microservice Deployment Dependencies

### Program

```java
package com.hexaware;

import java.util.*;

public class ServiceDeployment {

    static Map<String, List<String>> dependencies = new LinkedHashMap<>();

    static Set<String> completed = new HashSet<>();
    static Set<String> active = new HashSet<>();

    static List<String> deploymentOrder = new ArrayList<>();

    public static boolean checkDependencies(String service) {

        if (active.contains(service)) {
            return false;
        }

        if (completed.contains(service)) {
            return true;
        }

        active.add(service);

        for (String requiredService : dependencies.get(service)) {

            if (!checkDependencies(requiredService)) {
                return false;
            }
        }

        active.remove(service);
        completed.add(service);
        deploymentOrder.add(service);

        return true;
    }

    public static void performDeployment() {

        completed.clear();
        active.clear();
        deploymentOrder.clear();

        for (String service : dependencies.keySet()) {

            if (!checkDependencies(service)) {
                System.out.println("Circular dependency detected!");
                return;
            }
        }

        System.out.println("Deployment Order: " + deploymentOrder);
    }

    public static void main(String[] args) {

        dependencies.put("Cart", Arrays.asList("Pricing"));
        dependencies.put("Pricing", Arrays.asList("Inventory"));
        dependencies.put("Inventory", new ArrayList<>());
        dependencies.put("Payment", Arrays.asList("Pricing"));
        dependencies.put("Order", Arrays.asList("Cart", "Payment"));

        System.out.println("Without Circular Dependency:");
        performDeployment();

        dependencies.get("Inventory").add("Cart");

        System.out.println("\nWith Circular Dependency:");
        performDeployment();
    }
}
```

### Expected Output

```text
Without Circular Dependency:
Deployment Order: [Inventory, Pricing, Cart, Payment, Order]

With Circular Dependency:
Circular dependency detected!
```

### Explanation

I represented the microservice dependencies using a graph with an adjacency list. DFS is used to visit the required services before adding the current service to the deployment list. Two sets are maintained to track completed services and services currently being processed. If a service is encountered again while it is still being processed, a circular dependency is identified. This helps prevent an invalid deployment sequence.

### Complexity

| Operation | Best Case | Average Case | Worst Case |
|---|---|---|---|
| DFS Topological Sorting | O(V + E) | O(V + E) | O(V + E) |
| Cycle Detection | O(1) | O(V + E) | O(V + E) |

**Space Complexity:**

- Graph Storage: O(V + E)
- Auxiliary Space: O(V) for visited sets, deployment list and recursion stack.

Where:

- V = Number of microservices
- E = Number of dependencies

### Decision Table

| Problem | Data Structure / Algorithm | Reason |
|---|---|---|
| Representing service dependencies | Graph | Shows relationships between services |
| Visiting dependent services | DFS | Processes dependencies before the current service |
| Tracking processed services | HashSet | Avoids repeated processing |
| Detecting circular dependencies | DFS with active set | Identifies a service already in the current recursion path |
| Finding deployment sequence | Topological Sorting | Ensures dependencies are deployed first |
