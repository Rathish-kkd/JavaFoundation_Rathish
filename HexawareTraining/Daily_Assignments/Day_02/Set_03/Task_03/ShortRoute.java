package com.hexaware;
import java.util.ArrayList;
import java.util.LinkedList;
import java.util.Queue;

public class LogisticsGraph {

    static String[] hubs = {
        "Coimbatore", "Chennai", "Bangalore",
        "Hyderabad", "Mumbai", "Kochi",
        "Pune", "Delhi", "Kolkata", "Mysore"
    };

    static ArrayList<Integer>[] graph = new ArrayList[10];

    public static void initializeGraph() {

        for (int i = 0; i < graph.length; i++) {
            graph[i] = new ArrayList<>();
        }
    }

    public static void addEdge(int source, int destination) {

        graph[source].add(destination);
        graph[destination].add(source);
    }

    public static void bfs(int start, int end) {

        boolean[] visited = new boolean[10];
        int[] parent = new int[10];

        for (int i = 0; i < parent.length; i++) {
            parent[i] = -1;
        }

        Queue<Integer> queue = new LinkedList<>();

        visited[start] = true;
        queue.add(start);

        while (!queue.isEmpty()) {

            int current = queue.poll();

            if (current == end) {
                break;
            }

            for (int neighbour : graph[current]) {

                if (!visited[neighbour]) {

                    visited[neighbour] = true;
                    parent[neighbour] = current;
                    queue.add(neighbour);
                }
            }
        }

        if (!visited[end]) {
            System.out.println("No route available");
            return;
        }

        ArrayList<Integer> path = new ArrayList<>();

        int current = end;

        while (current != -1) {

            path.add(0, current);
            current = parent[current];
        }

        System.out.println("Shortest Route:");

        for (int i = 0; i < path.size(); i++) {

            System.out.print(hubs[path.get(i)]);

            if (i < path.size() - 1) {
                System.out.print(" -> ");
            }
        }

        System.out.println("\nTotal Hops: " + (path.size() - 1));
    }

    public static void dfs(int current, boolean[] visited) {

        visited[current] = true;

        System.out.print(hubs[current] + " ");

        for (int neighbour : graph[current]) {

            if (!visited[neighbour]) {
                dfs(neighbour, visited);
            }
        }
    }

    public static void main(String[] args) {

        initializeGraph();

        addEdge(0, 1);
        addEdge(0, 2);
        addEdge(0, 5);
        addEdge(1, 3);
        addEdge(2, 3);
        addEdge(2, 9);
        addEdge(3, 4);
        addEdge(4, 6);
        addEdge(4, 7);
        addEdge(6, 7);
        addEdge(7, 8);

        System.out.println("===== LOGISTICS NETWORK =====");

        System.out.println("\nAdjacency List:");

        for (int i = 0; i < graph.length; i++) {

            System.out.print(hubs[i] + " : ");

            for (int neighbour : graph[i]) {
                System.out.print(hubs[neighbour] + " ");
            }

            System.out.println();
        }

        
        System.out.println("\n===== BFS =====");

        System.out.println("Source: Coimbatore");
        System.out.println("Destination: Delhi");

        bfs(0, 7);

        System.out.println("\n===== DFS =====");

        System.out.println("Central Depot: Coimbatore");

        boolean[] visited = new boolean[10];

        System.out.println("Reachable Hubs:");

        dfs(0, visited);

        System.out.println();
    }
}

/*
Sample Output:

===== LOGISTICS NETWORK =====

Adjacency List:
Coimbatore : Chennai Bangalore Kochi
Chennai : Coimbatore Hyderabad
Bangalore : Coimbatore Hyderabad Mysore
Hyderabad : Chennai Bangalore Mumbai
Mumbai : Hyderabad Pune Delhi
Kochi : Coimbatore
Pune : Mumbai Delhi
Delhi : Mumbai Pune Kolkata
Kolkata : Delhi
Mysore : Bangalore

===== BFS =====
Source: Coimbatore
Destination: Delhi
Shortest Route:
Coimbatore -> Chennai -> Hyderabad -> Mumbai -> Delhi
Total Hops: 4

===== DFS =====
Central Depot: Coimbatore
Reachable Hubs:
Coimbatore Chennai Hyderabad Bangalore Mysore Mumbai Pune Delhi Kolkata Kochi

Explanation:

A Graph is a data structure used to represent
connections between different locations.

In this program, each hub is represented as a
vertex and each direct delivery route is an edge.

Adjacency List:
An ArrayList is used to store the directly
connected hubs for every hub.

BFS:
Breadth First Search uses a Queue to visit
hubs level by level.

It finds the shortest route in an unweighted
graph because it explores routes with fewer
hops before routes with more hops.

DFS:
Depth First Search uses recursion to explore
connected hubs deeply before backtracking.

It identifies all hubs reachable from the
central depot.

Time Complexity:

Building Adjacency List: O(V + E)
BFS: O(V + E)
DFS: O(V + E)

Space Complexity:

Adjacency List: O(V + E)
BFS: O(V)
DFS: O(V)

Here:
V = Number of hubs (vertices)
E = Number of direct routes (edges)

Conclusion:

An adjacency list efficiently represents
connections between delivery hubs.

BFS finds the route with the fewest hops,
while DFS identifies all reachable hubs
from the central depot.
*/

