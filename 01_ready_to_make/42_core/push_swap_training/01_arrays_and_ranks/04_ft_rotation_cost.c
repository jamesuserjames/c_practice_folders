#include <stdio.h>

int	ft_rotation_cost(int index, int size)
{
	
}

/*
GOAL:
Return signed shortest rotation count; positive is ra, negative is rra; ties favor ra.

TODO:
1. Validate the index (return 0 if invalid).
2. Compare forward and backward distances.
3. Return the signed cheaper distance.

EXPECTED OUTPUT:
Test 1: 2
Test 2: -1
Test 3: 3
Test 4: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_rotation_cost(2, 7));

	printf("Test 2: %d\n", ft_rotation_cost(6, 7));

	printf("Test 3: %d\n", ft_rotation_cost(3, 6));

	printf("Test 4: %d\n", ft_rotation_cost(0, 0));
	return (0);
}

/*
EDGE CASES:
Index zero, invalid index and ties.

LEARNING CHECK:
1. Why is the reverse distance size-index?
2. What does the sign mean?
3. What happens in a one-element stack?
4. How does this reduce operations?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
