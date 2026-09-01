import java.util.Scanner;

public class Ques1
{
	public static void  main(String[] args)
	{
		Scanner sc = new Scanner(System.in);
		System.out.println("Enter an integer:");
		int number = sc.nextInt();
		
		if (number <= 1)
		{
			System.out.println("Enter only positive integer");
			return;
		}	
		boolean isPrime = true;
		if (number <= 1)
		{
            isPrime = false;  
		}
		else
		{
			
		    for (int i = 2; i < number; i++)
		    {
			
		        if(i == 1)
				continue;
			    if (number % i == 0)
				{
					isPrime = false;
					break;
				}
		    }
	    }	
				
			    if(isPrime)
                  System.out.println("is prime number." );
			    else	
                  System.out.println("is not prime number");
    }
}		
			
				