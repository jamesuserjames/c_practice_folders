#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_base(unsigned long n, const char *digits, unsigned int base)
{
	
}

/*
GOAL:
Print unsigned numbers using a supplied digit alphabet and base.

TODO:
1. Identify the values provided by each test and what the result means.
2. Repeated division and remainder select a character from digits; recurse
before emitting it.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [0] (return: 1)
Test 2: [101] (return: 3)
Test 3: [f] (return: 1)
Test 4: [10] (return: 2)
Test 5: [FF] (return: 2)
Test 6: [42] (return: 2)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_base(0UL, "01", 2);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_base(5UL, "01", 2);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_base(15UL, "0123456789abcdef", 16);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_base(16UL, "0123456789abcdef", 16);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_6(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_base(255UL, "0123456789ABCDEF", 16);
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_print_base(42UL, "0123456789", 10);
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
Assume valid bases 2..16 and matching digit alphabet.

LEARNING CHECK:
1. What do the number, alphabet and base represent?
2. How do division and remainder select digits?
3. How should zero be represented?
4. How can this unify numeric conversions?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
