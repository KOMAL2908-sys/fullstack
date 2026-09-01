import java.util.Scanner;

class Student
{
	String name;
	int rollno;
	float marks;

    void dispalyDetails()
	{
		System.out.println("Name="+name);
		System.out.println("Roll no="+rollno);
		System.out.println("Marks="+marks);
    }
}	

public class Ques6					
{
	public static void main(String args[])
	{
		Scanner sc=new Scanner(System.in);
		
		Student s=new Student();
		
		System.out.print("Enter Name=");
		s.name=sc.nextLine();
		
		System.out.print("Enter Rollno=");
		s.rollno=sc.nextInt();
		
		System.out.print("Enter Marks=");
		s.marks=sc.nextFloat();
		
		System.out.println("\n---Student Detail---");
		s.dispalyDetails();
	}
}	
		