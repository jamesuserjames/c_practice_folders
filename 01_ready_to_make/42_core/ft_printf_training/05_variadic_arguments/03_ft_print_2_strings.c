#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_2_strings(int count, ...)
{
	
}

/*
GOAL:
Read exactly two string pointers using va_arg and print consecutively.

TODO:
1. Identify the values provided by each test and what the result means.
2. Use va_start/va_arg twice/va_end; count is always two; return printed
bytes.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.
Use the stdarg macros required by this variadic exercise.

EXPECTED OUTPUT:
Test 1: [abcd] (return: 4)
Test 2: [X] (return: 1)
Test 3: [hello!] (return: 6)
Test 4: [AB] (return: 2)
Test 5: [1234] (return: 4)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_2_strings(2, "ab", "cd");
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_2_strings(2, "", "X");
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_2_strings(2, "hello", "!");
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_2_strings(2, "A", "B");
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_5(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_2_strings(2, "12", "34");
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
Test strings are valid, non-NULL, and NUL-terminated.

LEARNING CHECK:
1. What does count represent in this drill?
2. What type is retrieved for each string?
3. What if one string is empty?
4. How does this help variadic %s output?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
