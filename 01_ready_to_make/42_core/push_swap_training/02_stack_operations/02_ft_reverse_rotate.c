#include <stdio.h>

typedef struct s_stack
{
	int	values[32];
	int	size;
}	t_stack;

void	ft_reverse_rotate(t_stack *stack)
{
	
}

/*
GOAL:
Move the last value to the top.

TODO:
1. Save the last value.
2. Shift existing values right, from the end.
3. Store the saved value at index zero.

EXPECTED OUTPUT:
Test 1: 2 3 1
Test 2: 9
*/

int	main(void)
{
	t_stack	stack = { { 3, 1, 2 }, 3 };
	t_stack	single = { { 9 }, 1 };

	ft_reverse_rotate(&stack);
	printf("Test 1: %d %d %d\n", stack.values[0],
		stack.values[1], stack.values[2]);

	ft_reverse_rotate(&single);
	printf("Test 2: %d\n", single.values[0]);
	return (0);
}

/*
EDGE CASES:
Empty and singleton stacks are no-ops.

LEARNING CHECK:
1. Why shift backward?
2. Which index is last?
3. How avoid overwriting values?
4. How does rra complement ra?

NOTE:
The function is intentionally empty. Implement it yourself.
Run after implementation to compare the resulting state.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
