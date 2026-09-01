#include <stdio.h>

int main()
{
    int a[10], n, i, key;
    int low, high, mid;
    int choice, pos = -1;

    printf("Enter size of array: ");
    scanf("%d", &n);

    printf("Enter elements: ");
    for(i = 0; i < n; i++)
    {
        scanf("%d", &a[i]);
    }

    printf("Enter element to search: ");
    scanf("%d", &key);

    printf("\n1. Linear Search");
    printf("\n2. Binary Search");
    printf("\nEnter your choice: ");
    scanf("%d", &choice);

    if(choice == 1)
    {
        for(i = 0; i < n; i++)
        {
            if(a[i] == key)
            {
                pos = i;
                break;
            }
        }
    }
    else if(choice == 2)
    {
        low = 0;
        high = n - 1;

        while(low <= high)
        {
            mid = (low + high) / 2;

            if(a[mid] == key)
            {
                pos = mid;
                break;
            }
            else if(a[mid] < key)
                low = mid + 1;
            else
                high = mid - 1;
        }
    }

    if(pos != -1)
        printf("Element found at position %d", pos + 1);
    else
        printf("Element not found");

    return 0;
}