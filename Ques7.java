import java.util.Scanner;

class Circle
{
	private int x,y;
	private double r;
	Circle()
	{
	  x=5;
	  y=5;
	  r=10;
	}
    Circle(int x,int y,double r)
	{
	    this.x=x;
		this.y=y;
		this.r=r;
    }
    public double area()
	{
		return Math.PI*r*r;		
	}
	public double circumference()
	{
	     return 2*Math.PI*r;	
	}
    	
}

public class Ques7
{
	public static void main(String args[])
	{
		Circle c=new Circle();
		Circle c1=new Circle(10,10,20);
		System.out.println("Area of Circle=" + c.area());
		System.out.println("Area of circumference=" + c.circumference());
		
		System.out.println("\nArea of Circle1=" + c1.area());
		System.out.println("Area of circumference1=" + c1.circumference());
    }
	
}
	
