#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_near_sorted.c <<'EOF'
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

void	ft_near_sorted(t_machine *m)
{
	
}

/*
GOAL:
Repair nearly sorted ranks, with a correct fallback for other inputs. Use ft_op only to mutate stacks. Codes: 0=pa, 1=pb, 2=ra, 3=rra, 4=rb, 5=rrb, 6=sa.

TODO:
1. Detect sorted or circularly sorted input.
2. Try a bounded local repair for small disturbances.
3. If not sorted, use a general sorting fallback.
4. Verify B is empty at completion.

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
	t_machine	first = { { { 0, 2, 1, 3, 4 }, 5 }, { { 0 }, 0 }, 0 };
	t_machine	second = { { { 0, 1, 2, 3, 4 }, 5 }, { { 0 }, 0 }, 0 };

	ft_near_sorted(&first);
	printf("Test 1: %d %d\n", first.a.size == 5
		&& first.a.values[0] == 0 && first.a.values[1] == 1
		&& first.a.values[2] == 2 && first.a.values[3] == 3
		&& first.a.values[4] == 4, first.b.size == 0);

	ft_near_sorted(&second);
	printf("Test 2: %d %d\n", second.a.size == 5
		&& second.a.values[0] == 0 && second.a.values[1] == 1
		&& second.a.values[2] == 2 && second.a.values[3] == 3
		&& second.a.values[4] == 4, second.b.size == 0);
	return (0);
}

/*
EDGE CASES:
Low inversion ratio can still hide a large disordered block.

LEARNING CHECK:
1. Why is circular sorting cheap?
2. Why is low disorder not a linear guarantee?
3. How do you bound repair attempts?
4. When must you fall back?

NOTE:
The function is intentionally empty. Implement it yourself.
The fixed-size array engine is only for practice. Add helpers if needed while retaining the Norm in your final implementation. The official universal O(n) low-disorder requirement is not mathematically achievable with this fixed inversion threshold; ask staff how to handle it. Do not claim a fallback is linear.
Run after implementation to compare the resulting state.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
