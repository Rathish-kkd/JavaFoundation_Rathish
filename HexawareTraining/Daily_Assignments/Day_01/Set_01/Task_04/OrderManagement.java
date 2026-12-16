
import java.util.Stack;
import java.util.Queue;
import java.util.LinkedList;

// Custom Stack
class CustomStack {

    int[] stack = new int[10];
    int top = -1;

    void push(int amount) {

        if (top == stack.length - 1) {
            System.out.println("Stack is full");
            return;
        }

        top++;
        stack[top] = amount;
    }

    int pop() {

        if (top == -1) {
            return -1;
        }

        int amount = stack[top];
        top--;

        return amount;
    }
}

// Custom Queue
class CustomQueue {

    int[] queue = new int[10];
    int count = 0;

    void enqueue(int orderId) {

        if (count == queue.length) {
            System.out.println("Queue is full");
            return;
        }

        queue[count] = orderId;
        count++;
    }

    int dequeue() {

        if (count == 0) {
            return -1;
        }

        int orderId = queue[0];

        for (int i = 0; i < count - 1; i++) {
            queue[i] = queue[i + 1];
        }

        count--;

        return orderId;
    }
}

public class OrderManagement {

    public static void main(String[] args) {

        // Custom Stack
        CustomStack cs = new CustomStack();

        int amount = 500;

        System.out.println("Custom Stack");
        System.out.println("Original Amount: " + amount);

        cs.push(amount);
        amount = 800;

        cs.push(amount);
        amount = 1000;

        System.out.println("Current Amount: " + amount);

        // Undo last edit
        amount = cs.pop();
        System.out.println("After First Undo: " + amount);

        amount = cs.pop();
        System.out.println("After Second Undo: " + amount);


        // Built-in Stack
        Stack<Integer> stack = new Stack<>();

        amount = 500;

        System.out.println("\nBuilt-in Stack");
        System.out.println("Original Amount: " + amount);

        stack.push(amount);
        amount = 800;

        stack.push(amount);
        amount = 1000;

        System.out.println("Current Amount: " + amount);

        // Undo last edit
        amount = stack.pop();
        System.out.println("After First Undo: " + amount);

        amount = stack.pop();
        System.out.println("After Second Undo: " + amount);


        // Custom Queue
        CustomQueue cq = new CustomQueue();

        cq.enqueue(101);
        cq.enqueue(102);
        cq.enqueue(103);

        System.out.println("\nCustom Queue");
        System.out.println("Dispatched Order: " + cq.dequeue());
        System.out.println("Dispatched Order: " + cq.dequeue());


        // Built-in Queue
        Queue<Integer> queue = new LinkedList<>();

        queue.add(101);
        queue.add(102);
        queue.add(103);

        System.out.println("\nBuilt-in Queue");
        System.out.println("Dispatched Order: " + queue.poll());
        System.out.println("Dispatched Order: " + queue.poll());
    }
}

/*
Expected Output:

Custom Stack
Original Amount: 500
Current Amount: 1000
After First Undo: 800
After Second Undo: 500

Built-in Stack
Original Amount: 500
Current Amount: 1000
After First Undo: 800
After Second Undo: 500

Custom Queue
Dispatched Order: 101
Dispatched Order: 102

Built-in Queue
Dispatched Order: 101
Dispatched Order: 102


Explanation:

Stack:
Follows LIFO. Stores previous order amounts and restores
them using pop() during undo.

Queue:
Follows FIFO. Dispatches orders in their arrival order.

Comparison:
Custom Stack: Push O(1), Pop O(1).
Built-in Stack: Push O(1) amortized, Pop O(1).
Custom Queue: Enqueue O(1), Dequeue O(n).
Built-in Queue: Enqueue O(1), Dequeue O(1).

Space Complexity: O(n) for storing n elements.

Custom structures have fixed capacity, while built-in
collections support dynamic capacity.
Built-in Queue avoids shifting elements during removal.
*/
