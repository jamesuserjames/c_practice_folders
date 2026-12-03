#include <stdio.h>

int	ft_bit_count(unsigned int max_rank)
{
	
}

/*
GOAL:
Return number of binary digits needed for the largest rank; zero needs zero passes.

TODO:
1. Initialize the bit counter.
2. Shift the rank right until zero.
3. Return the counter.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 3
Test 3: 7
Test 4: 9
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_bit_count(0));

	printf("Test 2: %d\n", ft_bit_count(7));

	printf("Test 3: %d\n", ft_bit_count(99));

	printf("Test 4: %d\n", ft_bit_count(499));
	return (0);
}

/*
EDGE CASES:
Zero and powers of two.

LEARNING CHECK:
1. Why unsigned?
2. What does shifting right do?
3. Why use largest rank?
4. How many radix passes are required?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
