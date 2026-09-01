#include <stdio.h>
#include <stdlib.h>

struct link
{
    int data;
    struct link *next;
};

typedef struct link node;

node *head = NULL;

void insert(node *);
void deleteNode(node *);
void display(node *);

int main()
{
    int choice;

    do
    {
        printf("\n\n===== SINGLY LINKED LIST =====");
        printf("\n1. Insert");
        printf("\n2. Delete");
        printf("\n3. Display");
        printf("\n4. Exit");

        printf("\n\nEnter your choice: ");
        scanf("%d", &choice);

        switch(choice)
        {
            case 1:
                insert(head);
                break;

            case 2:
                deleteNode(head);
                break;

            case 3:
                display(head);
                break;

            case 4:
                printf("\nProgram terminated.");
                break;

            default:
                printf("\nInvalid choice!");
        }
    } while(choice != 4);

   return 0;
}


void insert(node *ptr)
{
    node *newnode;
    int position, i;

    newnode = (node *)malloc(sizeof(node));

    printf("\nEnter data: ");
    scanf("%d", &newnode->data);

    printf("Enter position: ");
    scanf("%d", &position);

    newnode->next = NULL;

    if(position == 1)
    {
        newnode->next = head;
        head = newnode;

        printf("\nNode inserted at first.");
    }

    else if(position > 1)
    {
        if(head == NULL)
        {
            printf("\nList is empty.");
            free(newnode);
            return;
        }

        ptr = head;

        for(i = 1; i < position - 1 && ptr->next != NULL; i++)
        {
            ptr = ptr->next;
        }

        newnode->next = ptr->next;
        ptr->next = newnode;

        printf("\nNode inserted at position %d.", position);
    }

    else
    {
        printf("\nInvalid position!");
        free(newnode);
    }
}


void deleteNode(node *ptr)
{
    node *prev;
    int value;

    if(head == NULL)
    {
        printf("\nList is empty.");
        return;
    }

    printf("\nEnter value to delete: ");
    scanf("%d", &value);

    if(head->data == value)
    {
        ptr = head;
        head = head->next;
        free(ptr);

        printf("\nNode deleted successfully.");
        return;
    }

    ptr = head;

    while(ptr != NULL && ptr->data != value)
    {
        prev = ptr;
        ptr = ptr->next;
    }

    if(ptr == NULL)
    {
        printf("\nValue not found.");
    }
    else
    {
        prev->next = ptr->next;
        free(ptr);

        printf("\nNode deleted successfully.");
    }
}


void display(node *ptr)
{
    if(head == NULL)
    {
        printf("\nList is empty.");
        return;
    }

    printf("\nSingly Linked List:\n");

    ptr = head;

    while(ptr != NULL)
    {
        printf(" %d -> ", ptr->data);
        ptr = ptr->next;
    }

    printf("NULL");
}
