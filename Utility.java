public class Utility
{
	public static long factorial(long n)
	{
		long fact=1;
		
		for(long i=1;i<=n;i++)
		{
            fact=fact*i;
		}
        return fact;
    }
    
    public static boolean isprime(int n)
    {
		if(n<=1)
		{
			return false;
		}	
	    for(int i=2;i<=n;i++)
		{
            if(n%i==0)
            {
                return false;
            }
        }
        return  true;
    }
    
    public static boolean isEven(long num)
    {
        if(num%2==0)
            return true;
        else
            return false;
    }
    public static boolean isOdd(long value)
    {
        if(value%2!=0)
            return true;
        else
            return false;
    }
    public static void main(String args[])
    {
        System.out.println("Factorial of 8=" + Utility.factorial(8));
		System.out.println("Is it Prime number:-" + Utility.isprime(11)); 
		System.out.println("Is it Even number:-" + Utility.isEven(12));
		System.out.println("Is it Odd number:-" + Utility.isOdd(15));
	}
}	
	
	
	