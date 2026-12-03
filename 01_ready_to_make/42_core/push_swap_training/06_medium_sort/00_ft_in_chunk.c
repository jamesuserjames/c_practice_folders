#include <stdio.h>

int	ft_in_chunk(int rank, int lower, int upper)
{
	
}

/*
GOAL:
Return 1 if rank is inside the half-open interval [lower, upper).

TODO:
1. Compare the lower boundary inclusively.
2. Compare the upper boundary exclusively.
3. Return the combined condition.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 0
Test 3: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_in_chunk(5, 5, 10));

	printf("Test 2: %d\n", ft_in_chunk(10, 5, 10));

	printf("Test 3: %d\n", ft_in_chunk(4, 5, 10));
	return (0);
}

/*
EDGE CASES:
Empty ranges and last incomplete chunk.

LEARNING CHECK:
1. Why use a half-open interval?
2. Can a rank belong to two chunks?
3. How handle the last chunk?
4. Why are ranges based on ranks?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
