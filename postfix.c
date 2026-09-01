#include<stdio.h>
#define SIZE 50

void push(char st[], char value, int *top);
char pop(char st[], int *top);
int checkPriority(char ch);
void postfix(char s[]);

int main()
{
    char s[SIZE];

    printf("Enter Infix Expression : ");
    scanf("%s", s);

    printf("Postfix Expression : ");
    postfix(s);

    return 0;
}

void push(char st[], char value, int *top)
{
    if(*top == SIZE - 1)
	printf("\nStack Overflow");
    else
	st[++(*top)] = value;
}

char pop(char st[], int *top)
{
    if(*top == -1)
    {
	printf("\nStack Underflow");
	return '\0';
    }

    return st[(*top)--];
}

int checkPriority(char ch)
{
    if(ch == '*' || ch == '/')
	return 2;
    else if(ch == '+' || ch == '-')
	return 1;
    else
	return 0;
}

void postfix(char s[])
{
    int i, j, top;
    char ch, st[SIZE], ans[SIZE];

    top = -1;
    j = 0;

    for(i = 0; s[i] != '\0'; i++)
    {
		ch = s[i];

		if(ch == '(')
		{
		    push(st, ch, &top);
		}
		else if(ch == ')')
		{
	  	  while(top != -1 && st[top] != '(')
		  ans[j++] = pop(st, &top);

	    	if(top != -1)
			pop(st, &top);
		}
		else if(ch == '+' || ch == '-' || ch == '*' || ch == '/')
		{
	    	while(top != -1 && checkPriority(st[top]) >= checkPriority(ch))
			ans[j++] = pop(st, &top);
	   	    push(st, ch, &top);
		}
		else
		{
	    	ans[j++] = ch;
		}
    }

    while(top != -1)
	{
		ans[j++] = pop(st, &top);
    	ans[j] = '\0';
	}
    for(i = 0; i < j; i++)
	{
        printf("%c", ans[i]);
	}
    printf("\n");
}
