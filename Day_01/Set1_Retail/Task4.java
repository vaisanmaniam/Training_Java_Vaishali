package Set1_Retail;

import java.util.ArrayDeque;
import java.util.Queue;
import java.util.Deque;

public class Task4 {

    static class CustomStack {
        String[] stack = new String[100];
        int top = -1;

        void push(String value) {
            if (top == stack.length - 1) {
                System.out.println("Stack is full");
                return;
            }
            stack[++top] = value;
        }

        String pop() {
            if (top == -1) {
                return "Stack is empty";
            }
            return stack[top--];
        }

        String peek() {
            if (top == -1) {
                return "Stack is empty";
            }
            return stack[top];
        }

        boolean isEmpty() {
            return top == -1;
        }
    }

    static class CustomQueue {
        String[] queue = new String[100];
        int front = 0;
        int rear = -1;
        int size = 0;

        void enqueue(String value) {
            if (size == queue.length) {
                System.out.println("Queue is full");
                return;
            }

            rear = (rear + 1) % queue.length;
            queue[rear] = value;
            size++;
        }

        String dequeue() {
            if (size == 0) {
                return "Queue is empty";
            }

            String value = queue[front];
            front = (front + 1) % queue.length;
            size--;

            return value;
        }

        boolean isEmpty() {
            return size == 0;
        }
    }

    public static void main(String[] args) {

        System.out.println("CUSTOM STACK - UNDO ORDER EDIT");

        CustomStack stack = new CustomStack();

        stack.push("Order 101 amount changed to 500");
        stack.push("Order 102 address changed");
        stack.push("Order 103 status changed to packed");

        System.out.println("Last edit: " + stack.peek());
        System.out.println("Undo: " + stack.pop());
        System.out.println("Undo: " + stack.pop());
        System.out.println("Remaining edit: " + stack.peek());

        System.out.println("\nCUSTOM QUEUE - DISPATCH LINE");

        CustomQueue queue = new CustomQueue();

        queue.enqueue("Order 101");
        queue.enqueue("Order 102");
        queue.enqueue("Order 103");

        System.out.println("Dispatching: " + queue.dequeue());
        System.out.println("Dispatching: " + queue.dequeue());

        queue.enqueue("Order 104");

        System.out.println("Dispatching: " + queue.dequeue());
        System.out.println("Dispatching: " + queue.dequeue());

        System.out.println("\nBUILT-IN STACK - ARRAYDEQUE");

        Deque<String> builtInStack = new ArrayDeque<>();

        builtInStack.push("Order 201 edited");
        builtInStack.push("Order 202 edited");
        builtInStack.push("Order 203 edited");

        System.out.println("Undo: " + builtInStack.pop());
        System.out.println("Undo: " + builtInStack.pop());
        System.out.println("Remaining: " + builtInStack.peek());

        System.out.println("\nBUILT-IN QUEUE - ARRAYDEQUE");

        Queue<String> builtInQueue = new ArrayDeque<>();

        builtInQueue.offer("Order 201");
        builtInQueue.offer("Order 202");
        builtInQueue.offer("Order 203");

        System.out.println("Dispatching: " + builtInQueue.poll());
        System.out.println("Dispatching: " + builtInQueue.poll());

        builtInQueue.offer("Order 204");

        System.out.println("Dispatching: " + builtInQueue.poll());
        System.out.println("Dispatching: " + builtInQueue.poll());

        System.out.println("\nCOMPLEXITY COMPARISON");
        System.out.println("Stack Push: O(1)");
        System.out.println("Stack Pop: O(1)");
        System.out.println("Queue Enqueue: O(1)");
        System.out.println("Queue Dequeue: O(1)");

        System.out.println("\nCUSTOM AND BUILT-IN OPERATIONS COMPLETED");
    }
}
