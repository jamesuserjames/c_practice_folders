#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_count_digits(unsigned int n)
{
	
}

/*
GOAL:
Count base-10 digits, including one digit for zero.

TODO:
1. Identify the values provided by each test and what the result means.
2. Divide by 10 until the magnitude fits one digit.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 1
Test 3: 1
Test 4: 2
Test 5: 2
Test 6: 3
Test 7: 10
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_count_digits(0));

	printf("Test 2: %d\n", ft_count_digits(1));

	printf("Test 3: %d\n", ft_count_digits(9));

	printf("Test 4: %d\n", ft_count_digits(10));

	printf("Test 5: %d\n", ft_count_digits(99));

	printf("Test 6: %d\n", ft_count_digits(100));

	printf("Test 7: %d\n", ft_count_digits(4294967295U));
	return (0);
}

/*
EDGE CASES:
Zero, boundary values, and invalid inputs where applicable.

LEARNING CHECK:
1. What is the range of n?
2. How does division by ten affect digit count?
3. Why does zero have one digit?
4. How can digit counts help printf?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
The listed integer boundary values assume 32-bit int.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
