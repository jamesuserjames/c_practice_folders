#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_swap.c <<'EOF'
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
EOF

cat > 01_ft_rotate.c <<'EOF'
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
EOF

cat > 02_ft_reverse_rotate.c <<'EOF'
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
EOF

cat > 03_ft_push.c <<'EOF'
#include <stdio.h>

typedef struct s_stack
{
	int	values[32];
	int	size;
}	t_stack;

void	ft_push(t_stack *dst, t_stack *src)
{
	
}

/*
GOAL:
Transfer the top of src onto dst (capacity 32).

TODO:
1. Return if src is empty or dst full.
2. Make space at the front of dst.
3. Transfer the top and shift src left.
4. Update both sizes.

EXPECTED OUTPUT:
Test 1: 2 [3 9], 1 [1]
Test 2: 2 [3 9], 0
*/

int	main(void)
{
	t_stack	a = { { 3, 1 }, 2 };
	t_stack	b = { { 9 }, 1 };
	t_stack	empty = { { 0 }, 0 };

	ft_push(&b, &a);
	printf("Test 1: %d [%d %d], %d [%d]\n", b.size,
		b.values[0], b.values[1], a.size, a.values[0]);

	ft_push(&b, &empty);
	printf("Test 2: %d [%d %d], %d\n", b.size,
		b.values[0], b.values[1], empty.size);
	return (0);
}

/*
EDGE CASES:
Empty source, full destination and distinct stack objects.

LEARNING CHECK:
1. Which argument is destination?
2. Why shift destination first?
3. What must happen to sizes?
4. How can pa and pb share this function?

NOTE:
The function is intentionally empty. Implement it yourself.
Run after implementation to compare the resulting state.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
