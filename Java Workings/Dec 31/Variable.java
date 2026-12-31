import java.util.*;

public class Variable{

	//instance variables, non static variables, Heap memory
	String name;
	
	//static variables
	static String collegename;
	
	public static void main(String[] args) {
		
		//local variable, stack space
		int id;
		
		Variable vd = new Variable();
		vd.name = "Vaish";
		collegename = "siet college";
		id = 101;
		
		System.out.println(vd.name);
		System.out.println(collegename);
		System.out.println(id);
		
		{
			int i = 45;
			System.out.println(i);
		}
		
		// System.out.println(i); // Error: i cannot be resolved to a variable (out of scope)
		
		for(int i = 0; i <= 10; i++) {
			System.out.println(i);
		}
		
		// i++;
	}
}