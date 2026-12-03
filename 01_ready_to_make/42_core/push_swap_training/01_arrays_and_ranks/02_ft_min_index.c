#include <stdio.h>

int	ft_min_index(const int *values, int size)
{
	
}

/*
GOAL:
Return the index of the smallest value, or -1 for an empty array.

TODO:
1. Handle empty input.
2. Track the best index.
3. Compare every remaining value.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 0
Test 3: -1
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_min_index((int []){5, -2, 9}, 3));

	printf("Test 2: %d\n", ft_min_index((int []){8}, 1));

	printf("Test 3: %d\n", ft_min_index(NULL, 0));
	return (0);
}

/*
EDGE CASES:
Minimum at either endpoint, negative values.

LEARNING CHECK:
1. Why return an index?
2. Why initialize from the first element?
3. What if size is zero?
4. How does this support extraction?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
