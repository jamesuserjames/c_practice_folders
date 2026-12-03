#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_in_chunk.c <<'EOF'
#include <stdio.h>

int	ft_in_chunk(int rank, int lower, int upper)
{
	
}

/*
GOAL:
Return 1 if rank is inside the half-open interval [lower, upper).

TODO:
1. Compare the lower boundary inclusively.
2. Compare the upper boundary exclusively.
3. Return the combined condition.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 0
Test 3: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_in_chunk(5, 5, 10));

	printf("Test 2: %d\n", ft_in_chunk(10, 5, 10));

	printf("Test 3: %d\n", ft_in_chunk(4, 5, 10));
	return (0);
}

/*
EDGE CASES:
Empty ranges and last incomplete chunk.

LEARNING CHECK:
1. Why use a half-open interval?
2. Can a rank belong to two chunks?
3. How handle the last chunk?
4. Why are ranges based on ranks?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 01_ft_chunk_sort.c <<'EOF'
#include <stdio.h>

typedef struct s_stack
{
	int	values[32];
	int	size;
}	t_stack;

typedef struct s_machine
{
	t_stack	a;
	t_stack	b;
	int		moves;
}	t_machine;

void	ft_op(t_machine *m, int op);

void	ft_chunk_sort(t_machine *m)
{
	
}

/*
GOAL:
Sort ranks using square-root sized groups. Use ft_op only to mutate stacks. Codes: 0=pa, 1=pb, 2=ra, 3=rra, 4=rb, 5=rrb, 6=sa.

TODO:
1. Choose a width near sqrt(n).
2. Scan A once per group, pushing matching ranks into B.
3. Keep each group contiguous; process groups from highest to lowest on return.
4. Extract maxima within the active group without rotating through all other groups.

EXPECTED OUTPUT:
Test 1: 1 1
Test 2: 1 1
*/

static void	test_rotate(t_stack *s, int reverse)
{
	int	i;
	int	value;

	if (s->size < 2)
		return ;
	i = 0;
	if (reverse)
	{
		i = s->size - 1;
		value = s->values[i];
		while (i > 0)
		{
			s->values[i] = s->values[i - 1];
			i--;
		}
	}
	else
	{
		value = s->values[0];
		while (++i < s->size)
			s->values[i - 1] = s->values[i];
		i--;
	}
	s->values[i] = value;
}

static void	test_push(t_stack *dst, t_stack *src)
{
	int	i;

	if (!src->size || dst->size == 32)
		return ;
	i = dst->size;
	while (i > 0)
	{
		dst->values[i] = dst->values[i - 1];
		i--;
	}
	dst->values[0] = src->values[0];
	dst->size++;
	i = 0;
	while (++i < src->size)
		src->values[i - 1] = src->values[i];
	src->size--;
}

void	ft_op(t_machine *m, int op)
{
	int	tmp;

	m->moves++;
	if (op == 0)
		test_push(&m->a, &m->b);
	else if (op == 1)
		test_push(&m->b, &m->a);
	else if (op == 2 || op == 3)
		test_rotate(&m->a, op == 3);
	else if (op == 4 || op == 5)
		test_rotate(&m->b, op == 5);
	else if (op == 6 && m->a.size > 1)
	{
		tmp = m->a.values[0];
		m->a.values[0] = m->a.values[1];
		m->a.values[1] = tmp;
	}
}

int	main(void)
{
	t_machine	first = { { { 3, 0, 4, 1, 2 }, 5 }, { { 0 }, 0 }, 0 };
	t_machine	second = { { { 0, 1, 2, 3, 4 }, 5 }, { { 0 }, 0 }, 0 };

	ft_chunk_sort(&first);
	printf("Test 1: %d %d\n", first.a.size == 5
		&& first.a.values[0] == 0 && first.a.values[1] == 1
		&& first.a.values[2] == 2 && first.a.values[3] == 3
		&& first.a.values[4] == 4, first.b.size == 0);

	ft_chunk_sort(&second);
	printf("Test 2: %d %d\n", second.a.size == 5
		&& second.a.values[0] == 0 && second.a.values[1] == 1
		&& second.a.values[2] == 2 && second.a.values[3] == 3
		&& second.a.values[4] == 4, second.b.size == 0);
	return (0);
}

/*
EDGE CASES:
Last partial chunk, empty stack and chunk boundaries.

LEARNING CHECK:
1. Why are there sqrt(n) groups?
2. Why must return extraction be bounded?
3. How does rotating B affect group boundaries?
4. How would you prove the operation bound?

NOTE:
The function is intentionally empty. Implement it yourself.
The fixed-size array engine is only for practice. Add helpers if needed while retaining the Norm in your final implementation. One valid design processes each chunk independently: move its elements into B, sort that chunk by maximum extraction back onto A, then rotate the sorted chunk behind the remaining unsorted portion. Preserve the sorted suffix and scan only the unsorted portion. Prove the final orientation.
Run after implementation to compare the resulting state.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
