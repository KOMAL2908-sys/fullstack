import java.util.Scanner;

public class Que1
{
	public static void  main(String[] args)
	{
		Scanner sc = new Scanner(System.in);
		System.out.println("Enter an integer:");
		int n = sc.nextInt();
		for (int i = 1; i <= n;i++)
		{
			
		        if(i%3 == 0)
				{ 
			       continue;
				}
				
                if(i > 10)
				{
					System.out.println("Loop stopped beacuse i is greater than 10.");
					break;
				}
			    if(i%2 == 0)
			    {
                  System.out.println(i + " is Even number");
			    }
                else	
                {				
				  System.out.println(i + " is Odd number");
			    }
			
		}
	}
}		
			
				