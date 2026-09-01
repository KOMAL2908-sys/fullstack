#include<stdio.h>
#include<stdlib.h>

struct link
{
    int data;
    struct link *next;
};

typedef struct link node;
node *head = NULL;

void insert_all(node *);
void delete_all(node *);
void display(node *);

int main()
{
    int choice;

    do
    {
        printf("\n\n===== SINGLY CIRCULAR LINKED LIST =====");
        printf("\n1. Insert");
        printf("\n2. Delete");
        printf("\n3. Display");
        printf("\n4. Exit");

        printf("\n\nEnter your choice: ");
        scanf("%d", &choice);

        switch(choice)
        {
            case 1:
                insert_all(head);
                break;

            case 2:
                delete_all(head);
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

   
void insert_all(node *ptr)
{
    int pos, i;
    node *newnode;

    newnode = (node *)malloc(sizeof(node));

    printf("\nEnter node value: ");
    scanf("%d", &newnode->data);

	printf("\nEnter position: ");
    scanf("%d", &pos);

    
    if(pos == 1)
    {
        if(head== NULL)
        {
            newnode->next = newnode;
            head = newnode;
        }
        else
        {
            ptr = head;

            while(ptr->next != head)
            {
                ptr = ptr->next;
            }

            newnode->next = head;
            ptr->next = newnode;
            head = newnode;
        }
    }

    
    else
    {
        if(head== NULL)
        {
            printf("\nInvalid position");
            free(newnode);
            return;
        }

        ptr = head;

        for(i = 1; i < pos - 1; i++)
        {
            ptr = ptr->next;

            
            if(ptr == head)
            {
                printf("\nInvalid position");
                free(newnode);
                return;
            }
        }

        newnode->next = ptr->next;
        ptr->next = newnode;
    }

}

void delete_all(node *ptr)
{
    int pos, i;
    node *temp;

    if(head== NULL)
    {
        printf("\nList is empty");
        return;
    }

    printf("\nEnter position to delete: ");
    scanf("%d",&pos);

    if(pos < 1)
    {
        printf("\nInvalid position");
        return;
    }

    
    if(pos == 1)
    {
        

        if(head->next == head)
        {
            free(head);
            head = NULL;
        }
        else
        {
            ptr = head;

           
            while(ptr->next != head)
            {
                ptr = ptr->next;
            }

            temp = head;

            head = head->next;

            ptr->next = head;

            free(temp);
        }

        printf("\nFirst node deleted");
        return;
    }


   
    ptr = head;
    i = 1;

    
    while(i < pos - 1 && ptr->next != head)
    {
        ptr = ptr->next;
        i++;
    }


    
    if(i != pos - 1 || ptr->next == head)
    {
        printf("\nInvalid position");
        return;
    }


    
    temp = ptr->next;

    ptr->next = temp->next;

    free(temp);


    

    if(ptr->next == head)
    {
        printf("\nLast node deleted");
    }
    else
    {
        printf("\nMiddle node deleted");
    }
}


void display(node *ptr)
{
    if(head == NULL)
    {
        printf("\nList is empty");
        return;
    }

    ptr = head;

    printf("\nLinked List Data:\n");

    do
    {
        printf("%d -> ", ptr->data);
        ptr = ptr->next;
    }
    while(ptr != head);

    printf("START");
}
