#include <stdio.h>

typedef struct s_node
{
	int				value;
	struct s_node	*next;
	struct s_node	*prev;
}	t_node;

typedef struct s_stack
{
	t_node	*top;
	t_node	*bottom;
	int		size;
}	t_stack;

void	ft_attach_top(t_stack *stack, t_node *node)
{
	
}

/*
GOAL:
Attach a detached node at the top of a doubly linked stack.

TODO:
1. Set the new node links.
2. Update the old top if present.
3. Set bottom for an empty stack.
4. Update top and size.

EXPECTED OUTPUT:
Test 1: 1 [7 7]
Test 2: 2 [3 7] 1
*/

int	main(void)
{
	t_stack	stack = { NULL, NULL, 0 };
	t_node	first = { 7, NULL, NULL };
	t_node	second = { 3, NULL, NULL };

	ft_attach_top(&stack, &first);
	printf("Test 1: %d [%d %d]\n", stack.size,
		stack.top == &first ? first.value : -1,
		stack.bottom == &first ? first.value : -1);

	ft_attach_top(&stack, &second);
	printf("Test 2: %d [%d %d] %d\n", stack.size,
		stack.top == &second ? second.value : -1,
		stack.bottom == &first ? first.value : -1,
		second.next == &first && first.prev == &second);
	return (0);
}

/*
EDGE CASES:
Empty stack and detached nodes only; no allocation or freeing.

LEARNING CHECK:
1. What does prev point to at top?
2. When must bottom change?
3. Why require a detached node?
4. How can push reuse this?

NOTE:
The function is intentionally empty. Implement it yourself.
Run after implementation to compare the resulting state.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
