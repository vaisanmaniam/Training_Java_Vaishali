import java.util.*;

public class Check{

//odd or even    
public static void checkNum(int num) {
        if (num % 2 == 0) {
            System.out.println("Even");
        } else {
            System.out.println("odd");
        }
    }

    // check whether number is +ve, -ve or zero
    public static void checkSign(int num) {
        if (num > 0) {
            System.out.println("Positive");
        } else if (num < 0) {
            System.out.println("Negative");
        } else {
            System.out.println("Zero");
        }
    }

    public static void main(String[] args) {
        System.out.println("Enter a number");
        Scanner sc = new Scanner(System.in);
        int num = sc.nextInt();

        checkNum(num);
        checkSign(num);

      }
}