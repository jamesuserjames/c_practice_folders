#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_nullable(char *str)
{
	
}

/*
GOAL:
Print a valid string, or the literal (null) for a NULL pointer.

TODO:
1. Identify the values provided by each test and what the result means.
2. Check NULL first, then emit the selected string; count printed bytes.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [abc] (return: 3)
Test 2: [(null)] (return: 6)
Test 3: [] (return: 0)
Test 4: [A] (return: 1)
Test 5: [(null)] (return: 6)
Test 6: [42] (return: 2)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_nullable("abc");
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_nullable(NULL);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_nullable("");
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_nullable("A");
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_6(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_nullable(NULL);
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_print_nullable("42");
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
NULL is a pointer, distinct from an empty string.

LEARNING CHECK:
1. What can str contain?
2. What literal replaces NULL?
3. How does NULL differ from an empty string?
4. How does this help implement %s?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
