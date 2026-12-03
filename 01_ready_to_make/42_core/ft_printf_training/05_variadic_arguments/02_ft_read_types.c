#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_read_types(char type, ...)
{
	
}

/*
GOAL:
Read an int for d or a promoted char (int) for c; return its numeric
value.

TODO:
1. Identify the values provided by each test and what the result means.
2. Use va_arg(args, int) for both cases; char arguments undergo default
promotion.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.
Use the stdarg macros required by this variadic exercise.

EXPECTED OUTPUT:
Test 1: 42
Test 2: -7
Test 3: 65
Test 4: 122
Test 5: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_read_types('d', 42));

	printf("Test 2: %d\n", ft_read_types('d', -7));

	printf("Test 3: %d\n", ft_read_types('c', 'A'));

	printf("Test 4: %d\n", ft_read_types('c', 'z'));

	printf("Test 5: %d\n", ft_read_types('d', 0));
	return (0);
}

/*
EDGE CASES:
Contract supports only d and c; do not try va_arg(args, char).

LEARNING CHECK:
1. What does type select?
2. Why are chars retrieved as int?
3. What happens with a negative integer?
4. How does this help dispatch conversions?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
