#include<stdio.h>

void radixsort(int a[],int n)
{
	int i,j,k;
	int d;
	int b[10][10];
	int count[10];

	int place=1;

	for(i=0;i<10;i++)
	{
		count[i]=0;
	}

	for(i=0;i<n;i++)
	{
		d=a[i]/place;
		d=d%10;

		b[d][count[d]]=a[i];
		count[d]++;
	}

	k=0;

	for(i=0;i<10;i++)
	{
		for(j=0;j<count[i];j++)
		{
			a[k]=b[i][j];
			k++;
		}
	}


	place=10;

	for(i=0;i<10;i++)
	{
		count[i]=0;
	}

	for(i=0;i<n;i++)
	{
		d=a[i]/place;
		d=d%10;

		b[d][count[d]]=a[i];
		count[d]++;
	}

	k=0;

	for(i=0;i<10;i++)
	{
		for(j=0;j<count[i];j++)
		{
			a[k]=b[i][j];
			k++;
		}
	}


	place=100;

	for(i=0;i<10;i++)
	{
		count[i]=0;
	}

	for(i=0;i<n;i++)
	{
		d=a[i]/place;
		d=d%10;

		b[d][count[d]]=a[i];
		count[d]++;
	}

	k=0;

	for(i=0;i<10;i++)
	{
		for(j=0;j<count[i];j++)
		{
			a[k]=b[i][j];
			k++;
		}
	}
}

int main()
{
	int a[10];

	int n=10;

	int i;

	printf("Enter Array Elements:");

	for(i=0;i<n;i++)
	{
		scanf("%d",&a[i]);
	}

	radixsort(a,n);

	printf("Sorted array:-");

	
	for(i=0;i<n;i++)
	{
		printf(" %d",a[i]);
	}

	return 0;
}
