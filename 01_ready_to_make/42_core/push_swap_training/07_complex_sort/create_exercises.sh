#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_get_bit.c <<'EOF'
#include <stdio.h>

int	ft_get_bit(unsigned int rank, unsigned int bit)
{
	
}

/*
GOAL:
Return the selected binary digit (bit index starts at zero).

TODO:
1. Shift rank right by bit.
2. Mask the least significant bit.
3. Return the result; bit must be within unsigned int width.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 0
Test 3: 1
Test 4: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_get_bit(5, 0));

	printf("Test 2: %d\n", ft_get_bit(5, 1));

	printf("Test 3: %d\n", ft_get_bit(5, 2));

	printf("Test 4: %d\n", ft_get_bit(0, 0));
	return (0);
}

/*
EDGE CASES:
Zero rank and highest valid bit index.

LEARNING CHECK:
1. Why mask with 1?
2. What does bit zero mean?
3. Why avoid excessive shifts?
4. How does radix partition ranks?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 01_ft_radix_sort.c <<'EOF'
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

void	ft_radix_sort(t_machine *m)
{
	
}

/*
GOAL:
Sort compressed ranks using LSD binary radix. Use ft_op only to mutate stacks. Codes: 0=pa, 1=pb, 2=ra, 3=rra, 4=rb, 5=rrb, 6=sa.

TODO:
1. Determine number of bits from maximum rank.
2. For each bit inspect exactly the starting A size.
3. Push zeros to B and rotate ones in A.
4. Return all zeros to A before the next bit.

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

	ft_radix_sort(&first);
	printf("Test 1: %d %d\n", first.a.size == 5
		&& first.a.values[0] == 0 && first.a.values[1] == 1
		&& first.a.values[2] == 2 && first.a.values[3] == 3
		&& first.a.values[4] == 4, first.b.size == 0);

	ft_radix_sort(&second);
	printf("Test 2: %d %d\n", second.a.size == 5
		&& second.a.values[0] == 0 && second.a.values[1] == 1
		&& second.a.values[2] == 2 && second.a.values[3] == 3
		&& second.a.values[4] == 4, second.b.size == 0);
	return (0);
}

/*
EDGE CASES:
Zero ranks, powers of two, sorted input.

LEARNING CHECK:
1. Why is each pass stable?
2. Why use the initial size per pass?
3. How many moves per pass?
4. Why is the total O(n log n)?

NOTE:
The function is intentionally empty. Implement it yourself.
The fixed-size array engine is only for practice. Add helpers if needed while retaining the Norm in your final implementation.
Run after implementation to compare the resulting state.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
