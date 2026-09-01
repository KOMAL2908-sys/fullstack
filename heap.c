#include <stdio.h>

void heap(int a[], int n, int i)
{
    int large, temp;
    int l = 2 * i + 1;
    int r = 2 * i + 2;

    large = i;

    if(l < n && a[l] > a[large])
        large = l;

    if(r < n && a[r] > a[large])
        large = r;

    if(large != i)
    {
        temp = a[i];
        a[i] = a[large];
        a[large] = temp;

        heap(a, n, large);
    }
}

int main()
{
    int a[20], n, i, temp;

    printf("Enter number of elements: ");
    scanf("%d", &n);

    printf("Enter elements: ");
    for(i = 0; i < n; i++)
        scanf("%d", &a[i]);

   
    for(i = n / 2 - 1; i >= 0; i--)
        heap(a, n, i);

   
    for(i = n - 1; i > 0; i--)
    {
        temp = a[0];
        a[0] = a[i];
        a[i] = temp;

        heap(a, i, 0);
    }

    printf("Sorted elements: ");
    for(i = 0; i < n; i++)
        printf("%d ", a[i]);

    return 0;
}