#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_pointer(void *ptr)
{
	
}

/*
GOAL:
Implement the explicitly chosen NULL pointer representation (nil).

TODO:
1. Identify the values provided by each test and what the result means.
2. Check NULL and emit (nil); for non-NULL pointers print 0x followed by
hexadecimal address.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [(nil)] (return: 5)
Test 2: [(nil)] (return: 5)
Test 3: [(nil)] (return: 5)
Test 4: [(nil)] (return: 5)
Test 5: [(nil)] (return: 5)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_pointer(NULL);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_pointer(NULL);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_pointer(NULL);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_pointer(NULL);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_5(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_pointer(NULL);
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
Non-NULL pointer text depends on runtime address, so exact-output tests use NULL only.

LEARNING CHECK:
1. What can the pointer parameter represent?
2. What literal is required for NULL?
3. How many bytes does (nil) contain?
4. How does this exercise relate to %p?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
This drill uses (nil) by choice, independently of system printf.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
