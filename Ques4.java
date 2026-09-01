import java.util.Scanner;

class Ques4
{
    static void addition(int a[][], int b[][])
    {
        int c[][] = new int[3][3];
        int i, j;

        System.out.println("\nAddition of Matrix:");

        for(i=0; i<3; i++)
        {
            for(j=0; j<3; j++)
            {
                c[i][j] = a[i][j] + b[i][j];
                System.out.print(c[i][j] + " ");
            }
            System.out.println();
        }
    }

    static void subtraction(int a[][], int b[][])
    {
        int c[][] = new int[3][3];
        int i, j;

        System.out.println("\nSubtraction of Matrix:");

        for(i=0; i<3; i++)
        {
            for(j=0; j<3; j++)
            {
                c[i][j] = a[i][j] - b[i][j];
                System.out.print(c[i][j] + " ");
            }
            System.out.println();
        }
    }

    static void multiplication(int a[][], int b[][])
    {
        int c[][] = new int[3][3];
        int i, j, k;

        System.out.println("\nMultiplication of Matrix:");

        for(i=0; i<3; i++)
        {
            for(j=0; j<3; j++)
            {
                c[i][j] = 0;

                for(k=0; k<3; k++)
                {
                    c[i][j] = c[i][j] + a[i][k] * b[k][j];
                }

                System.out.print(c[i][j] + " ");
            }
            System.out.println();
        }
    }

    static void display(int a[][],int b[][])
    {
		int i,j;
		System.out.println("\nFirst Matrix:");

        for(i=0; i<3; i++)
        {
            for(j=0; j<3; j++)
            {
                System.out.print(a[i][j] + " ");
            }
            System.out.println();
        }

        System.out.println("\nSecond Matrix:");

        for(i=0; i<3; i++)
        {
            for(j=0; j<3; j++)
            {
                System.out.print(b[i][j] + " ");
            }
            System.out.println();
        }
	}

    public static void main(String args[])
    {
        Scanner sc = new Scanner(System.in);

        int a[][] = new int[3][3];
        int b[][] = new int[3][3];
        int i, j, choice;

        System.out.println("Enter First Matrix:");

        for(i=0; i<3; i++)
        {
            for(j=0; j<3; j++)
            {
                a[i][j] = sc.nextInt();
            }
        }

        System.out.println("Enter Second Matrix:");

        for(i=0; i<3; i++)
        {
            for(j=0; j<3; j++)
            {
                b[i][j] = sc.nextInt();
            }
        }
		display(a,b);
		addition(a, b);
		subtraction(a, b);
		multiplication(a, b);
    }
}
