#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_select_strategy.c <<'EOF'
#include <stdio.h>

int	ft_select_strategy(int requested, double disorder)
{
	
}

/*
GOAL:
Return 0 for simple, 1 for medium, 2 for complex, 3 for adaptive low. Requested 3 is adaptive; other valid IDs force their strategy.

TODO:
1. Honor explicitly forced modes.
2. For adaptive use the subject thresholds.
3. Return the selected internal method.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 3
Test 3: 1
Test 4: 2
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_select_strategy(0, 0.9));

	printf("Test 2: %d\n", ft_select_strategy(3, 0.1));

	printf("Test 3: %d\n", ft_select_strategy(3, 0.2));

	printf("Test 4: %d\n", ft_select_strategy(3, 0.5));
	return (0);
}

/*
EDGE CASES:
Forced modes must ignore disorder; exact threshold boundaries.

LEARNING CHECK:
1. Why separate requested and actual strategy?
2. What happens at 0.2?
3. What is the default requested mode?
4. What should benchmark report?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 01_ft_mini_push_swap.c <<'EOF'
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

void	ft_mini_push_swap(t_machine *m)
{
	
}

/*
GOAL:
Integrate rank-based sorting and operation counting in a miniature sorter. Use ft_op only to mutate stacks. Codes: 0=pa, 1=pb, 2=ra, 3=rra, 4=rb, 5=rrb, 6=sa.

TODO:
1. Check if A is already sorted.
2. Select a sorting method based on size.
3. Use only operation calls to change the stack.
4. Check final stack and operation count.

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

	ft_mini_push_swap(&first);
	printf("Test 1: %d %d\n", first.a.size == 5
		&& first.a.values[0] == 0 && first.a.values[1] == 1
		&& first.a.values[2] == 2 && first.a.values[3] == 3
		&& first.a.values[4] == 4, first.b.size == 0);

	ft_mini_push_swap(&second);
	printf("Test 2: %d %d\n", second.a.size == 5
		&& second.a.values[0] == 0 && second.a.values[1] == 1
		&& second.a.values[2] == 2 && second.a.values[3] == 3
		&& second.a.values[4] == 4, second.b.size == 0);
	return (0);
}

/*
EDGE CASES:
Empty, one element, sorted and reverse inputs.

LEARNING CHECK:
1. Why avoid moves for sorted input?
2. Where should operation counts be updated?
3. How would flags change selection?
4. How do you verify correctness?

NOTE:
The function is intentionally empty. Implement it yourself.
The fixed-size array engine is only for practice. Add helpers if needed while retaining the Norm in your final implementation. Extend the harness yourself with all 11 operations for the final project. This integration is a bounded practice model, not the submitted program.
Run after implementation to compare the resulting state.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
