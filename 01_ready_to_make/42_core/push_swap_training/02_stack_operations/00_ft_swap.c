#include <stdio.h>

typedef struct s_stack
{
	int	values[32];
	int	size;
}	t_stack;

void	ft_swap(t_stack *stack)
{
	
}

/*
GOAL:
Swap the top two array-stack values.

TODO:
1. Check size.
2. Exchange values using a temporary.

EXPECTED OUTPUT:
Test 1: 1 3 2
Test 2: 9
*/

int	main(void)
{
	t_stack	stack = { { 3, 1, 2 }, 3 };
	t_stack	single = { { 9 }, 1 };

	ft_swap(&stack);
	printf("Test 1: %d %d %d\n", stack.values[0],
		stack.values[1], stack.values[2]);

	ft_swap(&single);
	printf("Test 2: %d\n", single.values[0]);
	return (0);
}

/*
EDGE CASES:
Sizes zero and one must be unchanged.

LEARNING CHECK:
1. Where is the top?
2. Why a temporary?
3. What if size is one?
4. How does this model sa and sb?

NOTE:
The function is intentionally empty. Implement it yourself.
Run after implementation to compare the resulting state.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
