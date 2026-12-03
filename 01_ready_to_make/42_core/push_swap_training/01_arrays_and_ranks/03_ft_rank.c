#include <stdio.h>

int	ft_rank(const int *values, int size, int value)
{
	
}

/*
GOAL:
Return how many input values are strictly smaller than value.

TODO:
1. Start a counter at zero.
2. Scan the array.
3. Count smaller values without subtracting integers.

EXPECTED OUTPUT:
Test 1: 2
Test 2: 0
Test 3: 1
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_rank((int []){40, -8, 2}, 3, 40));

	printf("Test 2: %d\n", ft_rank((int []){40, -8, 2}, 3, -8));

	printf("Test 3: %d\n", ft_rank((int []){40, -8, 2}, 3, 2));
	return (0);
}

/*
EDGE CASES:
INT_MIN and INT_MAX; input must be unique for unique ranks.

LEARNING CHECK:
1. Why ranks start at zero?
2. Why do negatives no longer matter?
3. Why avoid subtraction?
4. How does radix use ranks?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
