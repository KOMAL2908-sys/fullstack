#include<stdio.h>
#include<stdlib.h>
#define MAX 5

void main()
{
	void push(int *top,int stack[],int newele);
    int pop(int *top,int stack[]);
    void peek(int *top,int stack[]);
    void display(int *top,int stack[]);

    int top=-1;
	int newele;
	int stack[MAX];
    int ch;
	

    do
	{
		 printf("\n\nStack Menu\n");
		 printf("1.push\n");
		 printf("2.pop\n");
		 printf("3.peek\n");
		 printf("4.display\n");
		 printf("5.Exit\n");

		 printf("Enter your choice=");
		 scanf("%d",&ch);
		 
		 switch(ch)
         {
		   case 1:
			   
			   push(&top,stack,newele);
			   break;
		   case 2:
			   printf("Remove element=%d", stack[top]);
			   pop(&top,stack);
			   break;
		   case 3:
			   peek(&top,stack);
			   break;
		   case 4 :
			   printf("\n stack element:-");
			   display(&top,stack);
			   break;
           case 5:
			   exit(0);
		   default :
			   printf("Invaild choice");
		 }
	}while(ch!=5);
}
void push(int *top,int stack[],int nele)
{
	if(*top<=MAX-1)
    {
		printf("Enter new element=");
	    scanf("%d",&nele);
		*top=*top+1;
		stack[*top]=nele;
    }
	else
	{
		printf("stack is overflow");
	}
}

int pop(int *top,int stack[])
{
	int rele;

	if(*top>=0)
    {
		rele=stack[*top];
		*top=*top-1;
    }
	 else
	{
		 printf("stack is empty");
	}
	return(rele);
}

void peek(int *top,int stack[])
{
	 if(*top==-1)
	 {
		 printf("stack is empty");
	 }
	 else
	 {
		 printf("\n top element is=%d",stack[*top]);
     }

}

void display(int *top,int stack[])
{
	int  i;

	for(i=*top;i>=0;i--)
	{
		printf(" %d ",stack[i]);
    }
}
         

