import java.util.Scanner;

public class Ques3
{  
    public static void main(String args[])
	{
	   Scanner sc=new Scanner(System.in);
	    
	   System.out.println("Enter string=");
       String str=sc.nextLine();
	   
	   System.out.println("Enter Character=");
	   char ch=sc.next().charAt(0);
	   
	   int count=0;
	   String lower=str.toLowerCase();
	   System.out.println("lower=" +lower);
	   
	   System.out.println("\n Character Index=");
	   for(int i=0; i<lower.length();i++)
	   {
           if(lower.charAt(i)==ch)
		   {
			   count++;
			   System.out.println(i + " ");
		   }
	   }
		if(count==0)
		{
            System.out.println("\nThis string not contain" + ch + " character");
		}
        else
        {
            System.out.println("\nFrequency="+ count);
		}
	}
}	