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

t_node	*ft_detach_top(t_stack *stack)
{
	
}

/*
GOAL:
Remove and return the top node without freeing it; return NULL if empty.

TODO:
1. Save the top.
2. Advance the top and fix prev.
3. Clear bottom if now empty.
4. Detach both links and decrement size.

EXPECTED OUTPUT:
Test 1: 1 1 1
Test 2: 1 0 1
Test 3: 1
*/

int	main(void)
{
	t_node	first = { 7, NULL, NULL };
	t_node	second = { 3, NULL, &first };
	t_stack	stack = { &first, &second, 2 };
	t_node	*node;

	first.next = &second;
	node = ft_detach_top(&stack);
	printf("Test 1: %d %d %d\n", node == &first, stack.size,
		first.next == NULL && second.prev == NULL);

	node = ft_detach_top(&stack);
	printf("Test 2: %d %d %d\n", node == &second, stack.size,
		stack.top == NULL && stack.bottom == NULL);

	printf("Test 3: %d\n", ft_detach_top(&stack) == NULL);
	return (0);
}

/*
EDGE CASES:
Empty and singleton stack; caller retains ownership of returned node.

LEARNING CHECK:
1. Why not free the node?
2. What happens to prev?
3. When is bottom cleared?
4. How does this enable O(1) push?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
