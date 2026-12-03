#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

char	ft_last_digit(unsigned int n)
{
	
}

/*
GOAL:
Convert the last decimal digit into its ASCII character.

TODO:
1. Identify the values provided by each test and what the result means.
2. Use remainder modulo 10, then add the character code for zero.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 1
Test 3: 9
Test 4: 0
Test 5: 2
Test 6: 9
*/

int	main(void)
{
	printf("Test 1: %c\n", ft_last_digit(0));

	printf("Test 2: %c\n", ft_last_digit(1));

	printf("Test 3: %c\n", ft_last_digit(9));

	printf("Test 4: %c\n", ft_last_digit(10));

	printf("Test 5: %c\n", ft_last_digit(42));

	printf("Test 6: %c\n", ft_last_digit(1239));
	return (0);
}

/*
EDGE CASES:
Zero, boundary values, and invalid inputs where applicable.

LEARNING CHECK:
1. What does n represent?
2. What does the remainder by ten yield?
3. What is the last digit of a multiple of ten?
4. How does this help decimal output?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
