import java.util.Scanner;

class Stack
{
    int size;
    int[] st;
    int top;
    int value, rele;

    Stack()
    {
        top = -1;
        size = 10;
        st = new int[size];
    }

	Stack(int size)
    {
        this.size = size;
        top = -1;
        st = new int[size];
    }
	
	public boolean isFull()
    {
        return top == size - 1;
    }
	
    public void push(int value)
    {
        st[++top] = value;
    }

    public int pop()
    {
        int rele;

        if(top < 0)
        {
            System.out.println("Stack is underflow");
            return -1;
        }
        else
        {
            rele = st[top--];
            return rele;
        }
    }

    public void traverse()
    {
        int i;

        if(top < 0)
        {
            System.out.println("Stack is empty");
        }
        else
        {	
			 System.out.println("Stack element :- "); 
            for(i = top; i >= 0; i--)
            {
                System.out.println(" " + st[i]);
            }
        }
    }
}

public class Ques8
{
    public static void main(String args[])
    {
        Scanner sc = new Scanner(System.in);

		System.out.print("Enter stack size = ");
        int n = sc.nextInt();

        Stack k = new Stack(n);

        int choice;

        do
        {
            System.out.println("\n--- Stack Menu ---");
            System.out.println("1. Push");
            System.out.println("2. Pop");
            System.out.println("3. Display");
            System.out.println("4. Exit");

            System.out.print("Enter your choice = ");
            choice = sc.nextInt();

            switch(choice)
            {
                case 1:
                    if(k.isFull())
					{
						System.out.println("Stack is overflow");
					}
					else
					{
						System.out.print("Enter new Element = ");
						k.value = sc.nextInt();
						k.push(k.value);
					}
					break;

                case 2:
                    k.rele = k.pop();
                    if(k.rele != -1)
                    {
                        System.out.println("Removed element = " + k.rele);
                    }
                    break;

                case 3:
                    k.traverse();
                    break;

                case 4:
                    System.out.println("Program ended");
                    break;

                default:
                    System.out.println("Invalid Choice");
            }

        }while(choice != 4);
    }
}