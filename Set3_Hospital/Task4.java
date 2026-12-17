package Set3_Hospital;

public class Task4 {

    static class PatientQueue {
        int[] queue = new int[100];
        int front = 0;
        int rear = -1;
        int size = 0;

        void enqueue(int patientId) {
            if (size == queue.length) {
                System.out.println("Queue is Full");
                return;
            }

            rear = (rear + 1) % queue.length;
            queue[rear] = patientId;
            size++;
        }

        void dequeue() {
            if (size == 0) {
                System.out.println("Queue is Empty");
                return;
            }

            System.out.println("Next Walk-in Patient: " + queue[front]);
            front = (front + 1) % queue.length;
            size--;
        }

        void display() {
            System.out.print("Walk-in Queue: ");

            for (int i = 0; i < size; i++) {
                System.out.print(queue[(front + i) % queue.length] + " ");
            }

            System.out.println();
        }
    }

    static class PatientStack {
        int[] stack = new int[100];
        int top = -1;

        void push(int patientId) {
            if (top == stack.length - 1) {
                System.out.println("Stack is Full");
                return;
            }

            stack[++top] = patientId;
        }

        void pop() {
            if (top == -1) {
                System.out.println("Stack is Empty");
                return;
            }

            System.out.println("Recently Viewed Patient: " + stack[top--]);
        }

        void display() {
            System.out.print("Recent Patients History: ");

            for (int i = top; i >= 0; i--) {
                System.out.print(stack[i] + " ");
            }

            System.out.println();
        }
    }

    public static void main(String[] args) {

        PatientQueue queue = new PatientQueue();

        queue.enqueue(101);
        queue.enqueue(102);
        queue.enqueue(103);

        queue.display();
        queue.dequeue();
        queue.display();

        System.out.println();

        PatientStack stack = new PatientStack();

        stack.push(201);
        stack.push(202);
        stack.push(203);

        stack.display();
        stack.pop();
        stack.display();

        System.out.println("\nQueue Enqueue and Dequeue: O(1)");
        System.out.println("Stack Push and Pop: O(1)");
    }
}
