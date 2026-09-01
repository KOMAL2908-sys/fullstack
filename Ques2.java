import java.util.Scanner;

public class Ques2
{
    public static void main (String[] args) 
	{
		Scanner sc = new Scanner(System.in);
        int[] a  = new int[5];
        int i,min,max;
		System.out.println("Enter 5 numbers:");
        
        for (i = 0; i < 5; i++)
		{ 
            a[i] = sc.nextInt();    
		}
        min = max = a[0];
        for ( i = 1; i < 5; i++)
		{			
             if(a[i]< min)
			 {
			    min = a[i];				 
		     }
			 if(a[i] > max)
		     {
                 max = a[i];
             }
	    }
	    System.out.println("Minimum value=" +min);
        System.out.println("Maximum value=" +max);
    }
}
