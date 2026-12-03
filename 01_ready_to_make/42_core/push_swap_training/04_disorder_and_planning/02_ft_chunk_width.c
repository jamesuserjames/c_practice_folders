#include <stdio.h>

int	ft_chunk_width(int size)
{
	
}

/*
GOAL:
Return ceil(sqrt(size)) for nonnegative size without math library calls.

TODO:
1. Handle zero.
2. Find the smallest integer width whose square covers size.
3. Avoid signed multiplication overflow.

EXPECTED OUTPUT:
Test 1: 10
Test 2: 11
Test 3: 0
Test 4: 23
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_chunk_width(100));

	printf("Test 2: %d\n", ft_chunk_width(101));

	printf("Test 3: %d\n", ft_chunk_width(0));

	printf("Test 4: %d\n", ft_chunk_width(500));
	return (0);
}

/*
EDGE CASES:
Perfect squares and INT_MAX.

LEARNING CHECK:
1. Why round up?
2. How avoid overflow?
3. How many chunks result?
4. Why use square-root sized chunks?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
