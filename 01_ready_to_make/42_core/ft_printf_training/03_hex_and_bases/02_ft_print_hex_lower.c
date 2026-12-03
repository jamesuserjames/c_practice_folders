#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_hex_lower(unsigned int n)
{
	
}

/*
GOAL:
Convert unsigned int to lowercase hexadecimal for %x.

TODO:
1. Identify the values provided by each test and what the result means.
2. Divide by 16 and print 0..9 then a..f.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [0] (return: 1)
Test 2: [9] (return: 1)
Test 3: [a] (return: 1)
Test 4: [f] (return: 1)
Test 5: [10] (return: 2)
Test 6: [ff] (return: 2)
Test 7: [ffffffff] (return: 8)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_hex_lower(0U);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_hex_lower(9U);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_hex_lower(10U);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_hex_lower(15U);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_7(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_hex_lower(16U);
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_print_hex_lower(255U);
	printf("] (return: %d)\n", ret);

	printf("Test 7: [");
	fflush(stdout);
	ret = ft_print_hex_lower(4294967295U);
	printf("] (return: %d)\n", ret);
}

int	main(void)
{
	test_cases_1_to_4();
	test_cases_5_to_7();
	return (0);
}

/*
EDGE CASES:
Zero, boundary values, and output errors where applicable.

LEARNING CHECK:
1. Why is n unsigned?
2. Which alphabet is used?
3. How does the output change at 16?
4. How does this implement %x?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
The listed integer boundary values assume 32-bit int.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
