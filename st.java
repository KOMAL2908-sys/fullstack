import java.util.Scanner;
class Student
{
	public static void main(String args[])
	{
		Scanner sc=new Scanner(System.in);
		
		System.out.printf("Enter student Roll no=");
		int rno=sc.nextInt();
		
		sc.nextLine();
		System.out.print("Enter student Name=");
		String name=sc.nextLine();
		
		System.out.println("Roll no=" + rno +" Name="+name);
	}
}
