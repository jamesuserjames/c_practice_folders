#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_write_string(const char *str)
{
	
}

/*
GOAL:
Traverse a string and print all characters in order.

TODO:
1. Identify the values provided by each test and what the result means.
2. Advance until the NUL byte, write each character, and return total
bytes.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [Hello] (return: 5)
Test 2: [] (return: 0)
Test 3: [A] (return: 1)
Test 4: [abc] (return: 3)
Test 5: [42] (return: 2)
Test 6: [some text] (return: 9)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_write_string("Hello");
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_write_string("");
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_write_string("A");
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_write_string("abc");
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_6(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_write_string("42");
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_write_string("some text");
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
1. What does str point to?
2. How do you traverse the string?
3. What happens for an empty string?
4. How does this help implement %s?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
