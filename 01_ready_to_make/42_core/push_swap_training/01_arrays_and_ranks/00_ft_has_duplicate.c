#include <stdio.h>

int	ft_has_duplicate(const int *values, int size)
{
	
}

/*
GOAL:
Detect repeated values in an array; return 1 for duplicates, otherwise 0.

TODO:
1. Compare distinct positions.
2. Return early on equality.
3. Handle sizes zero and one.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 0
Test 3: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_has_duplicate((int []){3, -1, 3}, 3));

	printf("Test 2: %d\n", ft_has_duplicate((int []){3, -1, 0}, 3));

	printf("Test 3: %d\n", ft_has_duplicate(NULL, 0));
	return (0);
}

/*
EDGE CASES:
Negative values and duplicates far apart.

LEARNING CHECK:
1. Why start the inner scan after i?
2. What is the comparison complexity?
3. Can zero appear twice?
4. Why reject duplicates before ranking?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
