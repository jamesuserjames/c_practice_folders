#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_dispatch_char(char spec, va_list args)
{
	
}

/*
GOAL:
Dispatch a specifier to the appropriate output logic using va_list.

TODO:
1. Identify the values provided by each test and what the result means.
2. Read the right promoted type from args for the specifier; return printed
count.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.
Use the stdarg macros required by this variadic exercise.

EXPECTED OUTPUT:
Test 1: [A] (return: 1)
Test 2: [Hi] (return: 2)
Test 3: [-42] (return: 3)
Test 4: [42] (return: 2)
Test 5: [ff] (return: 2)
Test 6: [FF] (return: 2)
*/

static int	test_dispatch(char spec, ...)
{
	va_list	args;
	int		ret;

	va_start(args, spec);
	ret = ft_dispatch_char(spec, args);
	va_end(args);
	return (ret);
}

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = test_dispatch('c', 'A');
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = test_dispatch('s', "Hi");
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = test_dispatch('d', -42);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = test_dispatch('u', 42U);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_6(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = test_dispatch('x', 255U);
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = test_dispatch('X', 255U);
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
The supplied test wrapper is test-only and builds a va_list.

LEARNING CHECK:
1. What do spec and args represent?
2. How does the specifier determine the retrieved type?
3. Why must write errors propagate?
4. How does dispatch simplify printf?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
