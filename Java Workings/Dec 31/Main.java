import java.util.*;

public class Main {
    /* Integer i;
    Short s;
    Long l;
    Float f1;
    Double d;
    Byte b;
    Character c;
    Boolean bl;*/

    public static void main(String[] args) {
        // Primitive types
        /*int i = 0;
        short s = 0;
        long l = 0;
        float f1 = 0.0f;
        double d = 0.0;
        byte b = 0;
        char c = 'a';
        boolean bl = false;

        System.out.println(i);
        System.out.println(s);
        System.out.println(l);
        System.out.println(f1);
        System.out.println(d);
        System.out.println(b);
        System.out.println(c);
        System.out.println(bl);*/

        //Wrapper class
        //Main obj = new Main();

        /* System.out.println(obj.i);
        System.out.println(obj.s);
        System.out.println(obj.l);
        System.out.println(obj.f1);
        System.out.println(obj.d);
        System.out.println(obj.b);
        System.out.println(obj.c);
        System.out.println(obj.bl);*/

        //Space Allocation
        /*System.out.println(Integer.BYTES);
        System.out.println(Long.BYTES);
        System.out.println(Byte.BYTES);*/

        //implicit casting
        /*double d = 12.34;
        int i = 35;
        double d1 = i; 

        //explicit casting
        int j = (int) d1; 

        //up casting
        Student s1 = new Student(101);
        Object o = s1;

        //Down casting
        Student s = (Student) o;

        //Division casting
        int a = 5, b = 2;
        float c = (float) a / b;

        System.out.println(d1);   // 35.0
        System.out.println(j);    // 35
        System.out.println(o);    // Student object reference
        System.out.println(s.id); // 101
        System.out.println(c); */   // 2.5

        // 1. Left-shift 
        System.out.println("Left-Shift");
        int num = 64;
        System.out.println("60 << 1: " + (60 << 1)); // 120 (60 * 2^1)
        System.out.println("60 << 2: " + (60 << 2)); // 240 (60 * 2^2)

        // 2. Right-shift 
        System.out.println("\nRight-Shift");
        System.out.println("60 >> 1: " + (60 >> 1));     // 30 (60 / 2^1)
        System.out.println("-60 >>> 1: " + (-60 >>> 1)); // 2147483618 

        // 3. Other bitwise operators (using 5 = 0101 and 7 = 0111)
        System.out.println("\nOther Bitwise Operators");
        int x = 5, y = 7;
        System.out.println("x & y (AND): " + (x & y)); // 5 (0101)
        System.out.println("x | y (OR):  " + (x | y)); // 7 (0111)
        System.out.println("x ^ y (XOR): " + (x ^ y)); // 2 (0010)
        System.out.println("~x (NOT):    " + (~x));    // -6 (inverse)

        // 4. Adding two numbers without arithmetic operators
        System.out.println("\nAdd Two Numbers Without Arithmetic Operators");
        int a = 5;
        int b = 7;

        while (b != 0) {
            int carry = a & b; 
            a = a ^ b;         
            b = carry << 1;   
        }

        System.out.println("Sum (5 + 7): " + a); // 12

        // 5. Swap of two numbers without a temporary variable 
        System.out.println("\nSwap of Two Numbers");
        int p = 10;
        int q = 20;
        System.out.println("Before swap: p = " + p + ", q = " + q);

        p = p ^ q; 
        q = p ^ q; 
        p = p ^ q; 

        System.out.println("After swap:  p = " + p + ", q = " + q);

        // 6. Swap of three numbers 
        System.out.println("\nSwap of Three Numbers-");
        int n1 = 10, n2 = 20, n3 = 30;
        System.out.println("Before swap: n1 = " + n1 + ", n2 = " + n2 + ", n3 = " + n3);

        n1 = n1 ^ n2 ^ n3;
        n2 = n1 ^ n2 ^ n3; // n2 becomes original n1 (10)
        n3 = n1 ^ n2 ^ n3; // n3 becomes original n2 (20)
        n1 = n1 ^ n2 ^ n3; // n1 becomes original n3 (30)

        System.out.println("After swap:  n1 = " + n1 + ", n2 = " + n2 + ", n3 = " + n3);

        // 7. Swap of four numbers 
        System.out.println("\nSwap of 4 numbers-");
        int m1 = 10, m2 = 20, m3 = 30, m4 = 40;
        System.out.println("Before swap: m1 = " + m1 + ", m2 = " + m2 + ", m3 = " + m3 + 	", m4 = " + m4);

        m1 = m1 ^ m2 ^ m3 ^ m4;
        m2 = m1 ^ m2 ^ m3 ^ m4; // m2 becomes original m1 (10)
        m3 = m1 ^ m2 ^ m3 ^ m4; // m3 becomes original m2 (20)
        m4 = m1 ^ m2 ^ m3 ^ m4; // m4 becomes original m3 (30)
        m1 = m1 ^ m2 ^ m3 ^ m4; // m1 becomes original m4 (40)

        System.out.println("After swap:  m1 = " + m1 + ", m2 = " + m2 + ", m3 = " + m3 + 	", m4 = " + m4);


	 // 8. Check if a year is a leap year or not
        System.out.println("\nCheck Leap Year");
        int year = 2024;

        if ((year % 4 == 0 && year % 100 != 0) || (year % 400 == 0)) {
            System.out.println(year + " is a Leap Year");
        } else {
            System.out.println(year + " is Not a Leap Year");
        }



    }
}
