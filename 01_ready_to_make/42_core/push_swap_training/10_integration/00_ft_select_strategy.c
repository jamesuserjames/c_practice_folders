#include <stdio.h>

int	ft_select_strategy(int requested, double disorder)
{
	
}

/*
GOAL:
Return 0 for simple, 1 for medium, 2 for complex, 3 for adaptive low. Requested 3 is adaptive; other valid IDs force their strategy.

TODO:
1. Honor explicitly forced modes.
2. For adaptive use the subject thresholds.
3. Return the selected internal method.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 3
Test 3: 1
Test 4: 2
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_select_strategy(0, 0.9));

	printf("Test 2: %d\n", ft_select_strategy(3, 0.1));

	printf("Test 3: %d\n", ft_select_strategy(3, 0.2));

	printf("Test 4: %d\n", ft_select_strategy(3, 0.5));
	return (0);
}

/*
EDGE CASES:
Forced modes must ignore disorder; exact threshold boundaries.

LEARNING CHECK:
1. Why separate requested and actual strategy?
2. What happens at 0.2?
3. What is the default requested mode?
4. What should benchmark report?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
