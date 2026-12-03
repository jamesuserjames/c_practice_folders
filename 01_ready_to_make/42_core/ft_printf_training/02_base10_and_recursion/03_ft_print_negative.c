#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_negative(int n)
{
	
}

/*
GOAL:
Print negative int values safely, including INT_MIN.

TODO:
1. Identify the values provided by each test and what the result means.
2. Convert to a wider signed type before negating, then print the minus
sign and magnitude.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [-1] (return: 2)
Test 2: [-9] (return: 2)
Test 3: [-10] (return: 3)
Test 4: [-42] (return: 3)
Test 5: [-2147483648] (return: 11)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_negative(-1);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_negative(-9);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_negative(-10);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_negative(-42);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_5(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_negative(-2147483647 - 1);
	printf("] (return: %d)\n", ret);
}

int	main(void)
{
	test_cases_1_to_4();
	test_cases_5_to_5();
	return (0);
}

/*
EDGE CASES:
The input contract is negative int values only.

LEARNING CHECK:
1. Why is n signed?
2. How is the minus sign counted?
3. Why is INT_MIN special?
4. How does this help %d?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
The listed integer boundary values assume 32-bit int.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
