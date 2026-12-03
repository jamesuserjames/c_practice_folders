#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_join_counts(int first, int second)
{
	
}

/*
GOAL:
Combine byte counts from successive operations; a negative result means
failure.

TODO:
1. Identify the values provided by each test and what the result means.
2. If either result is -1, return -1; otherwise return their sum.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 3
Test 3: 8
Test 4: -1
Test 5: -1
Test 6: 120
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_join_counts(0, 0));

	printf("Test 2: %d\n", ft_join_counts(1, 2));

	printf("Test 3: %d\n", ft_join_counts(3, 5));

	printf("Test 4: %d\n", ft_join_counts(10, -1));

	printf("Test 5: %d\n", ft_join_counts(-1, 7));

	printf("Test 6: %d\n", ft_join_counts(100, 20));
	return (0);
}

/*
EDGE CASES:
Both zero, one failure, both successes.

LEARNING CHECK:
1. What do first and second represent?
2. How are successful counts combined?
3. What if either count is -1?
4. Why must printf propagate errors?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
