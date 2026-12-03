#include <stdio.h>

typedef struct s_bench
{
	unsigned int	count[11];
	unsigned int	total;
}	t_bench;

void	ft_count_op(t_bench *bench, int op)
{
	
}

/*
GOAL:
Increment one operation counter and total for IDs 0 through 10; ignore invalid IDs.

TODO:
1. Validate the ID.
2. Increment its counter.
3. Increment total once, including combined operations.

EXPECTED OUTPUT:
Test 1: 3 2 1
Test 2: 3
*/

int	main(void)
{
	t_bench	bench = { { 0 }, 0 };

	ft_count_op(&bench, 0);
	ft_count_op(&bench, 0);
	ft_count_op(&bench, 8);
	printf("Test 1: %u %u %u\n", bench.total,
		bench.count[0], bench.count[8]);

	ft_count_op(&bench, -1);
	printf("Test 2: %u\n", bench.total);
	return (0);
}

/*
EDGE CASES:
Invalid operation ID; combined operation is counted once.

LEARNING CHECK:
1. Why separate per-op counters?
2. Why count rr once?
3. When should counters reset?
4. Which stream prints benchmark data?

NOTE:
The function is intentionally empty. Implement it yourself.
Run after implementation to compare the resulting state.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
