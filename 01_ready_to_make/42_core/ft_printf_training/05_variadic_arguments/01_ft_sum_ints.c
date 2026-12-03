#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_sum_ints(int count, ...)
{
	
}

/*
GOAL:
Sum exactly count variadic int values, including count zero.

TODO:
1. Identify the values provided by each test and what the result means.
2. Initialize accumulator to zero and call va_arg exactly count times.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.
Use the stdarg macros required by this variadic exercise.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 42
Test 3: 30
Test 4: 25
Test 5: 10
Test 6: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_sum_ints(0));

	printf("Test 2: %d\n", ft_sum_ints(1, 42));

	printf("Test 3: %d\n", ft_sum_ints(2, 10, 20));

	printf("Test 4: %d\n", ft_sum_ints(3, -5, 10, 20));

	printf("Test 5: %d\n", ft_sum_ints(4, 1, 2, 3, 4));

	printf("Test 6: %d\n", ft_sum_ints(3, 0, 0, 0));
	return (0);
}

/*
EDGE CASES:
Never request more arguments than actually provided.

LEARNING CHECK:
1. What does count specify?
2. How do you retrieve each integer?
3. What happens when count is zero?
4. How does this practice variadic traversal?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
