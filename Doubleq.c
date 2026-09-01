
#include<stdio.h>
#include<stdlib.h>
#define MAX 5

void Qinsert_front(int que[], int *r, int *f, int newele)
{
	int i;
    if((*f == 0 && *r ==MAX -1) || (*f == *r + 1))
    {

        printf("\nQueue Overflow");
        return;
	}

    printf("Enter new element =");
    scanf("%d",&newele);

	if(*f== -1 && *r == -1)
    {
		*f = *r =0;
    }
	else if(*f == 0)
    {
		*f = MAX -1;
    }
	else
    {
		*f = *f - 1;
    }
	que[*f] = newele;


}

void Qinsert_rear(int que[], int *r, int *f, int val)
{
    if(*f == -1 && *r == -1)
    {
        printf("Enter new element = ");
        scanf("%d", &val);

        *f = *r = 0;
        que[*r] = val;
    }
    else if(*r < MAX - 1)
    {
        printf("Enter new element = ");
        scanf("%d", &val);

        *r = *r + 1;
        que[*r] = val;
    }
    else
    {
        printf("Queue Overflow from Rear");
    }
}

int Qdelete_front(int que[], int *r, int *f)
{
    int rele;

    if(*f == -1)
    {
        printf("Queue Underflow");
        return -1;
    }

    rele = que[*f];

    if(*f == *r)
    {
        *f = *r = -1;
    }
    else
    {
        *f = *f + 1;
    }

    return rele;
}

int Qdelete_rear(int que[], int *r, int *f)
{
    int rmele;

    if(*r == -1)
    {
        printf("Queue Underflow");
        return -1;
    }

    rmele = que[*r];

    if(*f == *r)
    {
        *f = *r = -1;
    }
    else
    {
        *r = *r - 1;
    }

    return rmele;
}

void Qdisplay(int que[], int *r, int *f)
{
    int i;

    if(*f == -1)
    {
        printf("Queue is Empty");
    }
    else
    {
        printf("\nQueue Elements : ");

        for(i = *f; i <= *r; i++)
        {
            printf("%d ", que[i]);
        }

		
    }
}

int main()
{
    int fr = -1, re = -1;
    int newele, rele, ch, val, rmele;
    int que[MAX];

    while(1)
    {
        printf("\n\n--- DOUBLE QUEUE MENU ---");
        printf("\n1. Insert From Front");
        printf("\n2. Insert From Rear");
        printf("\n3. Delete From Front");
        printf("\n4. Delete From Rear");
        printf("\n5. Display");
        printf("\n6. Exit");

        printf("\nEnter Choice : ");
        scanf("%d", &ch);

        switch(ch)
        {
            case 1:
                Qinsert_front(que, &re, &fr, newele);
                break;

            case 2:
                Qinsert_rear(que, &re, &fr, val);
                break;

            case 3:
                rele = Qdelete_front(que, &re, &fr);
                if(rele != -1)
                    printf("Removed Element = %d", rele);
                break;

            case 4:
                rmele = Qdelete_rear(que, &re, &fr);
                if(rmele != -1)
                    printf("Removed Element = %d", rmele);
                break;

            case 5:
                Qdisplay(que, &re, &fr);
                break;

            case 6:
                exit(0);

            default:
                printf("Invalid Choice");
        }
    }
	return 0;
}
