#include <stdio.h>

int	ft_adaptive_regime(double disorder)
{
	
}

/*
GOAL:
Map disorder below 0.2 to 0, below 0.5 to 1, otherwise 2.

TODO:
1. Test the lower threshold first.
2. Apply the inclusive medium boundary.
3. Return high for the remaining valid values.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 1
Test 3: 1
Test 4: 2
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_adaptive_regime(0.199));

	printf("Test 2: %d\n", ft_adaptive_regime(0.2));

	printf("Test 3: %d\n", ft_adaptive_regime(0.499));

	printf("Test 4: %d\n", ft_adaptive_regime(0.5));
	return (0);
}

/*
EDGE CASES:
Domain is [0,1]; exact boundary values matter.

LEARNING CHECK:
1. Why is 0.2 medium?
2. Why is 0.5 high?
3. What complexity is requested for each?
4. Does low disorder guarantee linear moves?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
