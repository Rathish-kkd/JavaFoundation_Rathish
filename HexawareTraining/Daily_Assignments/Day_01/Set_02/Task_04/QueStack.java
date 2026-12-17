//Queue and Stack Implementation

package com.hexaware;

class ReviewQueue {
    int arr[] = new int[5];
    int front = 0;
    int rear = -1;
git add Daily_Assignments/Day_01/Set_02/Task_04/Queue.md
    void enqueue(int transaction) {
        if (rear == arr.length - 1) {
            System.out.println("Queue is Full");
        } else {
            arr[++rear] = transaction;
            System.out.println("Added to review: TX" + transaction);
        }
    }

    void dequeue() {
        if (front > rear) {
            System.out.println("Queue is Empty");
        } else {
            System.out.println("Reviewed: TX" + arr[front]);
            front++;
        }
    }

    void display() {
        if (front > rear) {
            System.out.println("Queue is Empty");
        } else {
            System.out.print("Review Queue: ");
            for (int i = front; i <= rear; i++) {
                System.out.print("TX" + arr[i] + " ");
            }
            System.out.println();
        }
    }
}

class AdjustmentStack {
    int arr[] = new int[5];
    int top = -1;

    void push(int adjustment) {
        if (top == arr.length - 1) {
            System.out.println("Stack is Full");
        } else {
            arr[++top] = adjustment;
            System.out.println("Adjustment added: " + adjustment);
        }
    }

    void pop() {
        if (top == -1) {
            System.out.println("Stack is Empty");
        } else {
            System.out.println("Reversed adjustment: " + arr[top]);
            top--;
        }
    }

    void display() {
        if (top == -1) {
            System.out.println("Stack is Empty");
        } else {
            System.out.print("Adjustment Stack: ");
            for (int i = top; i >= 0; i--) {
                System.out.print(arr[i] + " ");
            }
            System.out.println();
        }
    }
}

public class QueueStackDemo {

    public static void main(String[] args) {

        ReviewQueue queue = new ReviewQueue();

        System.out.println("--- Manual Review Queue ---");

        queue.enqueue(301);
        queue.enqueue(302);
        queue.enqueue(303);

        queue.display();
        queue.dequeue();
        queue.display();

        AdjustmentStack stack = new AdjustmentStack();

        System.out.println("\n--- Reverse Last Adjustment ---");

        stack.push(500);
        stack.push(1000);
        stack.push(1500);

        stack.display();
        stack.pop();
        stack.display();
    }
}





//OUTPUT

/*--- Manual Review Queue ---
Added to review: TX301
Added to review: TX302
Added to review: TX303
Review Queue: TX301 TX302 TX303
Reviewed: TX301
Review Queue: TX302 TX303

--- Reverse Last Adjustment ---
Adjustment added: 500
Adjustment added: 1000
Adjustment added: 1500
Adjustment Stack: 1500 1000 500
Reversed adjustment: 1500
Adjustment Stack: 1000 500


In this program, I implemented a Queue and a Stack using arrays without using Java collection classes.

The Queue follows FIFO (First In, First Out). The first transaction added to the review queue is processed first.

The Stack follows LIFO (Last In, First Out). The most recently added adjustment is reversed first.

Time and Space Complexity
Operation	Queue	Stack
Insert	O(1)	O(1)
Remove	O(1)	O(1)
Space	O(n)	O(n)
*/
