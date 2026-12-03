#include <stdio.h>

int	ft_combined_cost(int a, int b)
{
	
}

/*
GOAL:
Calculate rotation cost for signed rotation distances (small magnitudes).

TODO:
1. For same-direction rotations count the larger magnitude.
2. For opposite directions sum magnitudes.
3. Do not count the subsequent push.

EXPECTED OUTPUT:
Test 1: 5
Test 2: 5
Test 3: 8
Test 4: 2
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_combined_cost(3, 5));

	printf("Test 2: %d\n", ft_combined_cost(-3, -5));

	printf("Test 3: %d\n", ft_combined_cost(3, -5));

	printf("Test 4: %d\n", ft_combined_cost(0, -2));
	return (0);
}

/*
EDGE CASES:
Zero and opposite signs; inputs exclude INT_MIN and overflow.

LEARNING CHECK:
1. Why max for matching signs?
2. Which operation combines forward rotations?
3. Why opposite directions cannot combine?
4. How can this improve insertion?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
