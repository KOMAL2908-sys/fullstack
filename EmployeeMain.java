import java.util.Scanner;
public class EmployeeMain
{
	public static void main(String args[])
	{  
	   Scanner sc=new Scanner(System.in);
	   Employee emp=new Employee();
	   
	   System.out.print("emp Id=");
	   int empId=sc.nextInt();
	   emp.setempId(empId);
	   
	   sc.nextLine();
	   System.out.print("emp Name=");
	   String empName=sc.nextLine();
	   emp.setempName(empName);
	   
	   System.out.print("emp Salary=");
	   float empSalary=sc.nextFloat();
	   emp.setempSalary(empSalary);
	   
	   System.out.println();
	   
	   System.out.println("emp Id=" + emp.getempId());
	   System.out.println("emp Name=" + emp.getempName());
	   System.out.println("emp Salary=" + emp.getempSalary());
	}
}
/* for static input
   emp.setempId(1);
   emp.setempName("abc");
   emp.setempSalary(55000);
*/   
	   	