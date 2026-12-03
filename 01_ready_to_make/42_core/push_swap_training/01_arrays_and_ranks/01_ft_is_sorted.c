#include <stdio.h>

int	ft_is_sorted(const int *values, int size)
{
	
}

/*
GOAL:
Return 1 if values are strictly ascending; empty and single arrays are sorted.

TODO:
1. Compare each adjacent pair.
2. Stop on a non-increasing pair.
3. Return 1 if no violation exists.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 0
Test 3: 1
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_is_sorted((int []){-3, 0, 4}, 3));

	printf("Test 2: %d\n", ft_is_sorted((int []){2, 1, 3}, 3));

	printf("Test 3: %d\n", ft_is_sorted(NULL, 0));
	return (0);
}

/*
EDGE CASES:
Empty input, equal neighbors and reversed input.

LEARNING CHECK:
1. Why only adjacent pairs?
2. What about duplicates?
3. What is the worst comparison count?
4. Why check before emitting moves?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
