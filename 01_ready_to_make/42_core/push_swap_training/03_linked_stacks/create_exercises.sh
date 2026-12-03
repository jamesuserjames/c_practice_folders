#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_attach_top.c <<'EOF'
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
EOF

cat > 01_ft_detach_top.c <<'EOF'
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
EOF

cat > 02_ft_rotate_links.c <<'EOF'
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
EOF

echo "Exercises reset successfully!"
