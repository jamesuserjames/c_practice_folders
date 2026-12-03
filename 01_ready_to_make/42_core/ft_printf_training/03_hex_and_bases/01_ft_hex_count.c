#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_hex_count(unsigned int n)
{
	
}

/*
GOAL:
Count the base-16 digits needed for an unsigned number.

TODO:
1. Identify the values provided by each test and what the result means.
2. Divide by sixteen until the remaining value is below sixteen.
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
Test 7: 8
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_hex_count(0U));

	printf("Test 2: %d\n", ft_hex_count(1U));

	printf("Test 3: %d\n", ft_hex_count(15U));

	printf("Test 4: %d\n", ft_hex_count(16U));

	printf("Test 5: %d\n", ft_hex_count(255U));

	printf("Test 6: %d\n", ft_hex_count(256U));

	printf("Test 7: %d\n", ft_hex_count(4294967295U));
	return (0);
}

/*
EDGE CASES:
Zero, boundary values, and invalid inputs where applicable.

LEARNING CHECK:
1. What does n represent?
2. How does division by 16 affect the digit count?
3. Why does zero need one digit?
4. How does this help hexadecimal output?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
The listed integer boundary values assume 32-bit int.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
