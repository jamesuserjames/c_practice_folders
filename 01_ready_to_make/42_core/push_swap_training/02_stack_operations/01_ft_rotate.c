#include <stdio.h>

typedef struct s_stack
{
	int	values[32];
	int	size;
}	t_stack;

void	ft_rotate(t_stack *stack)
{
	
}

/*
GOAL:
Move the first value to the bottom.

TODO:
1. Save the first value.
2. Shift the remaining values left.
3. Restore the saved value at the end.

EXPECTED OUTPUT:
Test 1: 1 2 3
Test 2: 9
*/

int	main(void)
{
	t_stack	stack = { { 3, 1, 2 }, 3 };
	t_stack	single = { { 9 }, 1 };

	ft_rotate(&stack);
	printf("Test 1: %d %d %d\n", stack.values[0],
		stack.values[1], stack.values[2]);

	ft_rotate(&single);
	printf("Test 2: %d\n", single.values[0]);
	return (0);
}

/*
EDGE CASES:
Empty and singleton stacks are no-ops.

LEARNING CHECK:
1. Which value is saved?
2. Why shift left?
3. What if size is zero?
4. How does ra move a target?

NOTE:
The function is intentionally empty. Implement it yourself.
Run after implementation to compare the resulting state.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
