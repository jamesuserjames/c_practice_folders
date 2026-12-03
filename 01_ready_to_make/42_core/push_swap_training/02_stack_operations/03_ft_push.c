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
