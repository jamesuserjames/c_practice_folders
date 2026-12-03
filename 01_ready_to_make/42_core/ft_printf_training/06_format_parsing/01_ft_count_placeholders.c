#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_count_placeholders(const char *format)
{
	
}

/*
GOAL:
Count supported % conversion pairs, treating %% as one conversion.

TODO:
1. Identify the values provided by each test and what the result means.
2. Walk format; if % is followed by a supported specifier, count it and
skip two chars.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 1
Test 3: 2
Test 4: 1
Test 5: 2
Test 6: 3
Test 7: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_count_placeholders("hello"));

	printf("Test 2: %d\n", ft_count_placeholders("%d"));

	printf("Test 3: %d\n", ft_count_placeholders("%d %s"));

	printf("Test 4: %d\n", ft_count_placeholders("%%"));

	printf("Test 5: %d\n", ft_count_placeholders("x%%y%d"));

	printf("Test 6: %d\n", ft_count_placeholders("%x %X %p"));

	printf("Test 7: %d\n", ft_count_placeholders(""));
	return (0);
}

/*
EDGE CASES:
Inputs contain no dangling or invalid percent sequences.

LEARNING CHECK:
1. What does format point to?
2. How are conversion pairs counted?
3. How is %% counted?
4. How does this help parse a format string?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
