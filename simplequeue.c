#include <stdio.h>
#include<stdlib.h>
#define MAX 5

void insert(int q[], int *front, int *rear)
{
    if (*rear == MAX - 1)
    {
        printf("Queue Full\n");
        return;
    }

    if (*front == -1)
        *front = 0;

    (*rear)++;

    printf("Enter Element: ");
    scanf("%d", &q[*rear]);
}

void delete(int q[], int *front, int *rear)
{
    if (*front == -1 || *front > *rear)
    {
        printf("Queue Empty\n");
        return;
    }

    printf("Deleted Element = %d\n", q[*front]);

    (*front)++;
}


void display(int q[], int front, int rear)
{
    int i;

    if (front == -1 || front > rear)
    {
        printf("Queue Empty\n");
        return;
    }

    printf("Queue : ");

    for (i = front; i <= rear; i++)
    {
        printf("%d ", q[i]);
    }

    printf("\n");
}

int main()
{
    int q[MAX];
    int front = -1, rear = -1;
    int choice;

    do
    {
        printf("\n1.Insert");
        printf("\n2.Delete");
        printf("\n3.Display");
        printf("\n4.Exit");

        printf("\nEnter Choice : ");
        scanf("%d", &choice);

        switch (choice)
        {
        case 1:
            insert(q, &front, &rear);
            break;

        case 2:
            delete(q, &front, &rear);
            break;

        
        case 3:
            display(q, front, rear);
            break;

        case 4:
            printf("Program End");
            exit(0);

        default:
            printf("Invalid Choice");
        }

    } while (choice != 5);

    return 0;
}