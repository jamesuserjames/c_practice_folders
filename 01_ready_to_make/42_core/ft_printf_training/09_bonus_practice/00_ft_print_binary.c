#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_binary(unsigned int n)
{
	
}

/*
GOAL:
Print unsigned integers in binary.

TODO:
1. Identify the values provided by each test and what the result means.
2. Recurse using base 2, then print the final remainder.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [0] (return: 1)
Test 2: [1] (return: 1)
Test 3: [10] (return: 2)
Test 4: [101] (return: 3)
Test 5: [1000] (return: 4)
Test 6: [11111111] (return: 8)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_binary(0U);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_binary(1U);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_binary(2U);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_binary(5U);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_6(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_binary(8U);
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_print_binary(255U);
	printf("] (return: %d)\n", ret);
}

int	main(void)
{
	test_cases_1_to_4();
	test_cases_5_to_6();
	return (0);
}

/*
EDGE CASES:
Zero, boundary values, and output errors where applicable.

LEARNING CHECK:
1. What does n represent?
2. How are binary digits extracted?
3. How is zero printed?
4. How does this extend base conversion?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
