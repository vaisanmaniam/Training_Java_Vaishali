import java.util.*;

public class Student1{
    int id;
    String name;
    double m1, m2, m3;

    public Student1(int id, String name, double m1, double m2, double m3) {
        this.id = id;
        this.name = name;
        this.m1 = m1;
        this.m2 = m2;
        this.m3 = m3;
    }

    public void printResult() {
        double total = m1 + m2 + m3;
        double avg = total / 3.0;
        String result;

        if (avg >= 70) {
            result = "Distinction";
        } else if (avg >= 60 && avg < 70) {
            result = "First Class";
        } else if (avg >= 50 && avg < 60) {
            result = "Second Class";
        } else if (avg >= 40 && avg < 50) {
            result = "Third Class";
        } else {
            result = "Failed";
        }

        System.out.println("Student Report");
        System.out.println("Id: " + id);
        System.out.println("Name: " + name);
        System.out.println("marks: " + m1 + ", " + m2 + ", " + m3);
        System.out.println("total: " + total);
        System.out.printf("Avg: %.2f\n", avg);
        System.out.println("Result: " + result);
    }

    public static void main(String[] args) {
        Student1 student = new Student1(101, "Vaishu", 98.5, 72.0, 84.3);
        student.printResult();
    }
}