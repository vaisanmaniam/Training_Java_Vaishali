package Set2_Banking;

public class Task4 {

    static class ReviewQueue {
        int[] queue = new int[100];
        int front = 0;
        int rear = -1;
        int size = 0;

        void enqueue(int id) {
            if (size == queue.length) {
                System.out.println("Queue is Full");
                return;
            }

            rear = (rear + 1) % queue.length;
            queue[rear] = id;
            size++;
        }

        void dequeue() {
            if (size == 0) {
                System.out.println("Queue is Empty");
                return;
            }

            System.out.println("Reviewed Transaction: " + queue[front]);
            front = (front + 1) % queue.length;
            size--;
        }

        void display() {
            System.out.print("Manual Review Queue: ");

            for (int i = 0; i < size; i++) {
                System.out.print(queue[(front + i) % queue.length] + " ");
            }

            System.out.println();
        }
    }

    static class AdjustmentStack {
        int[] stack = new int[100];
        int top = -1;

        void push(int adjustment) {
            if (top == stack.length - 1) {
                System.out.println("Stack is Full");
                return;
            }

            stack[++top] = adjustment;
        }

        void pop() {
            if (top == -1) {
                System.out.println("Stack is Empty");
                return;
            }

            System.out.println("Reversed Last Adjustment: " + stack[top--]);
        }

        void display() {
            System.out.print("Adjustment Stack: ");

            for (int i = top; i >= 0; i--) {
                System.out.print(stack[i] + " ");
            }

            System.out.println();
        }
    }

    public static void main(String[] args) {

        ReviewQueue queue = new ReviewQueue();

        queue.enqueue(101);
        queue.enqueue(102);
        queue.enqueue(103);

        queue.display();
        queue.dequeue();
        queue.display();

        System.out.println();

        AdjustmentStack stack = new AdjustmentStack();

        stack.push(500);
        stack.push(1000);
        stack.push(1500);

        stack.display();
        stack.pop();
        stack.display();

        System.out.println("\nQueue Complexity: O(1) for enqueue and dequeue");
        System.out.println("Stack Complexity: O(1) for push and pop");
    }
}
