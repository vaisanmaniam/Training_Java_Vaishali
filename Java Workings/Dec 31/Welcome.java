import java.util.*;

public class Welcome {

	public static void main(String[] args) {
		/*System.out.println("Welcome");
		System.out.println(Integer.MAX_VALUE);
		System.out.println(Integer.MIN_VALUE);
		Integer i=2147483647;
		System.out.println(i+3);
		System.out.println(Runtime.getRuntime());
		System.out.println(Runtime.version());
		System.out.println(System.getProperty("java.vm.name"));
		System.out.println(Runtime.getRuntime().freeMemory());
		System.out.println(Runtime.getRuntime().totalMemory());*/


double pi=3.14;
Student s1=new Student(101);
Student s2=s1;
System.out.println(s1.id);
System.out.println(s2.id);
s1.id=300;
System.out.println(s1.id);
System.out.println(s2.id);
s2.id=500;
System.out.println(s1.id);
System.out.println(s2.id);
System.out.println(Thread.currentThread());
System.out.println(s1);
Welcome w=new Welcome();
System.out.println(w);
s1=null;
System.out.println(s2.id);
//System.gc();


}

}
