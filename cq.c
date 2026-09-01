#include<stdio.h>
#include<stdlib.h>
#define max 5

void insert(int cq[],int *f, int *r, int ele)
{
	if((*f==0 && *r==max-1) || (abs(*f-*r)==-1))
    {
		 printf("cq is full...");

    }
	else
	{
		printf("Enter new element");
		scanf("%d",&ele);
		if (*r == max-1)
        {
			  *r=0;
			  cq[*r]=ele;
        }
		else
		{
			if (*f == -1 && *r == -1)
            {
				*f=*r=0;
				cq[*r]=ele;
            }
			else
			{
				*r = *r+1;
				cq[*r]=ele;
			}

		}
	}
}
int delete (int cq[],int *f,int*r)
{
	int rele = 0;
	if ( *f == 1 && *r == -1)
	{
		 printf("cq is empty...");
	}
	else
	{
		if(*f == max-1)
		{
			rele = cq[*f],
			*f=0;
		}
		else
		{
		     if(*f == *r)
			 {
			       rele = cq[*f];
			       *f = *r = -1;
			 }

    
	         else
			 {   
		            rele = cq[*f];
		            *f = *f+1;
			 }
		}
	}
	return(rele);
}
void display(int cq[],int *r, int *f)
{
	int i;
	if(*f == -1 && *r == -1)
    {
		printf("cq is empty");
    }
	else
    {
		printf("cq element:-");
		for(i=*f; i<=*r;i++)
        {
			printf("%d", cq[i]);
        }
    }
}
void main()
{
	int *fr,*re;
	int ele,rele,ch;
	int cq[max];

	*fr=*re=-1;

    printf("hello");
	while(1)
	{ 
		printf("\n\n --cq menu--");
		printf("\n 1.Insert");
		printf("\n 2.Delete");
		printf("\n 3.Display");
		printf("\n 4.EGxit");
		
		printf("\n Enter your choice:-");
		scanf("%d",&ch);

		switch(ch)
		{
		    case 1:
				insert(cq,re,fr,ele);
				break;
            case 2:
				rele=delete(cq,re,fr);
				printf("Remove element:- %d",rele);
				break;
			case 3:
				display(cq,re,fr);
				break;
            case 4:
				exit(0);
			default:
				printf("Invaild choice");
		}
    }
}


