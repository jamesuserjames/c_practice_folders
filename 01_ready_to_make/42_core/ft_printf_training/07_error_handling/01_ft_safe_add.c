#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_safe_add(int count, int ret)
{
	
}

/*
GOAL:
Accumulate successful byte counts, propagating write errors.

TODO:
1. Identify the values provided by each test and what the result means.
2. If count or ret equals -1, return -1; otherwise return the sum.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 5
Test 3: 10
Test 4: -1
Test 5: -1
Test 6: 120
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_safe_add(0, 1));

	printf("Test 2: %d\n", ft_safe_add(3, 2));

	printf("Test 3: %d\n", ft_safe_add(10, 0));

	printf("Test 4: %d\n", ft_safe_add(-1, 2));

	printf("Test 5: %d\n", ft_safe_add(4, -1));

	printf("Test 6: %d\n", ft_safe_add(100, 20));
	return (0);
}

/*
EDGE CASES:
Assume the sum is within the int range.

LEARNING CHECK:
1. What do count and ret represent?
2. When can the values be added?
3. What if either value is -1?
4. How does this preserve printf error propagation?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
