#include <stdio.h>
#include <stdlib.h>

struct node
{
    int data;
    struct node *next;
};

void insert(struct node **head)
{
    struct node *newnode,*temp;

    newnode=(struct node *)malloc(sizeof(struct node));

    printf("Enter Data: ");
    scanf("%d",&newnode->data);

    if(*head==NULL)
    {
        *head=newnode;
        newnode->next=*head;
    }
    else
    {
        temp=*head;

        while(temp->next!=*head)
        {
            temp=temp->next;
        }

        newnode->next=*head;
        temp->next=newnode;
        *head=newnode;
    }
}

void display(struct node *head)
{
    struct node *temp;

    if(head==NULL)
    {
        printf("List Empty\n");
        return;
    }

    temp=head;

    do
    {
        printf("%d ",temp->data);
        temp=temp->next;

    }while(temp!=head);

    printf("\n");
}

int main()
{
    struct node *head=NULL;
    int choice;

    do
    {   printf("\n Singley Double link list");
        printf("\n1.Insert");
        printf("\n2.Display");
        printf("\n3.Exit");

        printf("\nEnter Choice : ");
        scanf("%d",&choice);

        switch(choice)
        {
            case 1:
                insert(&head);
                break;

            case 2:
                display(head);
                break;

            case 3:
                break;

            default:
                printf("Invalid Choice");
        }

    }while(choice!=3);

    return 0;
}
