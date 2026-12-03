#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_strlen_local(const char *str)
{
	
}

/*
GOAL:
Count characters before the terminating NUL byte.

TODO:
1. Identify the values provided by each test and what the result means.
2. Use a counter and walk until str[index] == 0.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 5
Test 2: 0
Test 3: 1
Test 4: 2
Test 5: 5
Test 6: 6
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_strlen_local("hello"));

	printf("Test 2: %d\n", ft_strlen_local(""));

	printf("Test 3: %d\n", ft_strlen_local("a"));

	printf("Test 4: %d\n", ft_strlen_local("42"));

	printf("Test 5: %d\n", ft_strlen_local("a b c"));

	printf("Test 6: %d\n", ft_strlen_local("abcdef"));
	return (0);
}

/*
EDGE CASES:
Only valid NUL-terminated strings; no NULL unless specified.

LEARNING CHECK:
1. What does str point to?
2. What terminates the count?
3. What is the length of an empty string?
4. How can length help with %s?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
