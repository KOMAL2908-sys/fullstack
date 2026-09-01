#include<stdio.h>

int partition(int a[],int l,int r)
{
	int i,j,p,temp;

	p=a[l];
	i=l;
	j=r;

	while(i<j)
	{
		while(a[i]<=p && i<r)
		{
			i++;
		}

		while(a[j]>p)
		{
			j--;
		}

		if(i<j)
		{
			temp=a[i];
			a[i]=a[j];
			a[j]=temp;
		}
	}

	temp=a[l];
	a[l]=a[j];
	a[j]=temp;

	return j;

}

void quicksort(int a[],int l,int r)
{
	int j;

	if(l<r)
	{
		j=partition(a,l,r);
		quicksort(a,l,j-1);
		quicksort(a,j+1,r);
	}
}

int main()
{
	int a[100];
	int n,i;

	printf("Enter size of elements=");
	scanf("%d",&n);

	printf("Enter Elements:-");

	for(i=0;i<n;i++)
	{
		scanf(" %d ",& a[i]);
	}

	quicksort(a,0,n-1);

	printf("Sorted Array:-");

	for(i=0;i<n;i++)
	{
		printf(" %d ", a[i]);
	}

	return 0;
}
