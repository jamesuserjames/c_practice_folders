#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

char	ft_hex_digit(unsigned int digit, char format)
{
	
}

/*
GOAL:
Map values 0..15 to lowercase or uppercase hex characters.

TODO:
1. Identify the values provided by each test and what the result means.
2. Use digit tables or conditionals; never confuse numeric 10 with the
character a.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 9
Test 3: a
Test 4: f
Test 5: A
Test 6: F
Test 7: e
*/

int	main(void)
{
	printf("Test 1: %c\n", ft_hex_digit(0, 'x'));

	printf("Test 2: %c\n", ft_hex_digit(9, 'x'));

	printf("Test 3: %c\n", ft_hex_digit(10, 'x'));

	printf("Test 4: %c\n", ft_hex_digit(15, 'x'));

	printf("Test 5: %c\n", ft_hex_digit(10, 'X'));

	printf("Test 6: %c\n", ft_hex_digit(15, 'X'));

	printf("Test 7: %c\n", ft_hex_digit(14, 'x'));
	return (0);
}

/*
EDGE CASES:
Only digit values 0..15 and formats x/X are in scope.

LEARNING CHECK:
1. What range is valid for the digit?
2. How does the case selector affect the alphabet?
3. What happens at the transition from 9 to 10?
4. How does this help %x and %X?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
