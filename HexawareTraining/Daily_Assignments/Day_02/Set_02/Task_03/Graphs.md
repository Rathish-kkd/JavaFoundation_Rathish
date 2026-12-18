# Day 2 – Set 2 – Task 3: Claim Approval Using Graphs

## File Name: `ClaimApprovalGraph.java`

### Problem Description

The insurance claim approval process contains multiple stages. A claim may move from one stage to another depending on the approval process.

A directed graph is used to represent these stages and connections.

The program performs two operations:

1. Uses **Breadth First Search (BFS)** to find the shortest path between two approval stages.
2. Uses **Depth First Search (DFS)** to detect whether the graph contains a cycle.

## Java Code

```java
import java.util.*;

public class ClaimApprovalGraph {

    HashMap<String, ArrayList<String>> approvalGraph = new HashMap<>();

    void addStage(String stage) {
        approvalGraph.putIfAbsent(stage, new ArrayList<>());
    }

    void connectStages(String from, String to) {
        addStage(from);
        addStage(to);

        approvalGraph.get(from).add(to);
    }

    ArrayList<String> findShortestPath(String start, String destination) {

        ArrayList<String> path = new ArrayList<>();

        if (!approvalGraph.containsKey(start) ||
            !approvalGraph.containsKey(destination)) {
            return path;
        }

        Queue<String> queue = new LinkedList<>();
        HashSet<String> visited = new HashSet<>();
        HashMap<String, String> parent = new HashMap<>();

        queue.add(start);
        visited.add(start);
        parent.put(start, null);

        while (!queue.isEmpty()) {

            String current = queue.poll();

            if (current.equals(destination)) {

                String stage = destination;

                while (stage != null) {
                    path.add(0, stage);
                    stage = parent.get(stage);
                }

                return path;
            }

            for (String next : approvalGraph.get(current)) {

                if (!visited.contains(next)) {

                    visited.add(next);
                    parent.put(next, current);
                    queue.add(next);
                }
            }
        }

        return path;
    }

    boolean checkCycle() {

        HashSet<String> visited = new HashSet<>();
        HashSet<String> currentPath = new HashSet<>();

        for (String stage : approvalGraph.keySet()) {

            if (findCycle(stage, visited, currentPath)) {
                return true;
            }
        }

        return false;
    }

    boolean findCycle(String stage, HashSet<String> visited,
                      HashSet<String> currentPath) {

        if (currentPath.contains(stage)) {
            return true;
        }

        if (visited.contains(stage)) {
            return false;
        }

        visited.add(stage);
        currentPath.add(stage);

        for (String next : approvalGraph.get(stage)) {

            if (findCycle(next, visited, currentPath)) {
                return true;
            }
        }

        currentPath.remove(stage);

        return false;
    }

    public static void main(String[] args) {

        ClaimApprovalGraph claims = new ClaimApprovalGraph();

        claims.connectStages("Registration", "Assessment");
        claims.connectStages("Assessment", "Surveyor");
        claims.connectStages("Assessment", "Settlement");
        claims.connectStages("Surveyor", "Settlement");

        System.out.println("Shortest Approval Path:");

        ArrayList<String> path =
                claims.findShortestPath("Registration", "Settlement");

        if (path.isEmpty()) {
            System.out.println("No path found");
        } else {
            System.out.println(String.join(" -> ", path));
        }

        System.out.println("\nCycle Detection:");

        if (claims.checkCycle()) {
            System.out.println("Cycle Detected");
        } else {
            System.out.println("No Cycle Detected");
        }

        ClaimApprovalGraph testGraph = new ClaimApprovalGraph();

        testGraph.connectStages("Registration", "Assessment");
        testGraph.connectStages("Assessment", "Surveyor");
        testGraph.connectStages("Surveyor", "Registration");

        System.out.println("\nTesting Cyclic Graph:");

        if (testGraph.checkCycle()) {
            System.out.println("Cycle Detected");
        } else {
            System.out.println("No Cycle Detected");
        }
    }
}
```

## Graph Representation

The claim approval process is represented using a directed graph.

```text
       Registration
             |
             v
        Assessment
