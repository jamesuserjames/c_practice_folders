#include <stdio.h>

int	ft_get_bit(unsigned int rank, unsigned int bit)
{
	
}

/*
GOAL:
Return the selected binary digit (bit index starts at zero).

TODO:
1. Shift rank right by bit.
2. Mask the least significant bit.
3. Return the result; bit must be within unsigned int width.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 0
Test 3: 1
Test 4: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_get_bit(5, 0));

	printf("Test 2: %d\n", ft_get_bit(5, 1));

	printf("Test 3: %d\n", ft_get_bit(5, 2));

	printf("Test 4: %d\n", ft_get_bit(0, 0));
	return (0);
}

/*
EDGE CASES:
Zero rank and highest valid bit index.

LEARNING CHECK:
1. Why mask with 1?
2. What does bit zero mean?
3. Why avoid excessive shifts?
4. How does radix partition ranks?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
