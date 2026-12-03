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

void	ft_rotate_links(t_stack *stack)
{
	
}

/*
GOAL:
Rotate a doubly linked stack by changing links, not values.

TODO:
1. Handle sizes below two.
2. Detach the top logically.
3. Append it after bottom.
4. Maintain both endpoint links and size.

EXPECTED OUTPUT:
Test 1: 1 1 1
Test 2: 1
*/

int	main(void)
{
	t_node	first = { 7, NULL, NULL };
	t_node	second = { 3, NULL, &first };
	t_stack	stack = { &first, &second, 2 };
	t_stack	empty = { NULL, NULL, 0 };

	first.next = &second;
	ft_rotate_links(&stack);
	printf("Test 1: %d %d %d\n", stack.top == &second,
		stack.bottom == &first, second.next == &first
		&& first.prev == &second && first.next == NULL
		&& second.prev == NULL && stack.size == 2);

	ft_rotate_links(&empty);
	printf("Test 2: %d\n", empty.top == NULL);
	return (0);
}

/*
EDGE CASES:
Two nodes share the same endpoints before rewiring; no allocation.

LEARNING CHECK:
1. Why keep bottom?
2. Which links become NULL?
3. Why preserve size?
4. Why is this O(1) runtime?

NOTE:
The function is intentionally empty. Implement it yourself.
Run after implementation to compare the resulting state.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
