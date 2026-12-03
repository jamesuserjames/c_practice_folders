#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_get_first_int(int count, ...)
{
	
}

/*
GOAL:
Read the first integer from a variadic argument list.

TODO:
1. Identify the values provided by each test and what the result means.
2. Use va_start, va_arg(args, int), va_end; count is at least 1.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.
Use the stdarg macros required by this variadic exercise.

EXPECTED OUTPUT:
Test 1: 42
Test 2: -7
Test 3: 10
Test 4: 0
Test 5: 2147483647
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_get_first_int(1, 42));

	printf("Test 2: %d\n", ft_get_first_int(1, -7));

	printf("Test 3: %d\n", ft_get_first_int(3, 10, 20, 30));

	printf("Test 4: %d\n", ft_get_first_int(2, 0, 9));

	printf("Test 5: %d\n", ft_get_first_int(1, 2147483647));
	return (0);
}

/*
EDGE CASES:
Never read when no variadic argument was supplied.

LEARNING CHECK:
1. What does count describe?
2. How do you access the first variadic int?
3. Why must an argument actually exist?
4. How does va_arg help printf?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
The listed integer boundary values assume 32-bit int.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
