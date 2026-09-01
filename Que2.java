import java.util.Arrays;

public class Que2
{
    public static void main(String[] args) 
	{
        int[] numbers = new int[5];

        
        for (int i = 0; i < 5; i++) 
		{
            numbers[i] = Integer.parseInt(args[i]);
        }
		
        Arrays.sort(numbers);

        System.out.println("Minimum: " + numbers[0]);
        System.out.println("Maximum: " + numbers[4]);
    }
}


