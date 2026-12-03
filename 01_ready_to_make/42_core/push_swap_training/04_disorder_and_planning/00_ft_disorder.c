#include <stdio.h>

double	ft_disorder(const int *values, int size)
{
	
}

/*
GOAL:
Compute inverted pairs divided by all pairs; return 0 for fewer than two values.

TODO:
1. Visit every pair i < j.
2. Count inversions and total pairs using a wide type.
3. Divide using floating point.

EXPECTED OUTPUT:
Test 1: 0.17
Test 2: 1.00
Test 3: 0.00
*/

int	main(void)
{
	printf("Test 1: %.2f\n", ft_disorder((int []){1, 3, 2, 4}, 4));

	printf("Test 2: %.2f\n", ft_disorder((int []){4, 3, 2, 1}, 4));

	printf("Test 3: %.2f\n", ft_disorder(NULL, 0));
	return (0);
}

/*
EDGE CASES:
Zero pairs, sorted input and large pair counts.

LEARNING CHECK:
1. Why count pairs not neighbors?
2. Why use floating division?
3. What is reverse disorder?
4. Why measure before moves?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
