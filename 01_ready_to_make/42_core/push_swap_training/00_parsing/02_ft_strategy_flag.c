#include <stdio.h>

int	ft_strategy_flag(const char *text)
{
	
}

/*
GOAL:
Map --simple, --medium, --complex, --adaptive to 0, 1, 2, 3; return -1 for other strings.

TODO:
1. Compare the complete token without external strcmp.
2. Reject prefixes and unknown flags.
3. Return the matching strategy ID.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 2
Test 3: 3
Test 4: -1
Test 5: -1
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_strategy_flag("--simple"));

	printf("Test 2: %d\n", ft_strategy_flag("--complex"));

	printf("Test 3: %d\n", ft_strategy_flag("--adaptive"));

	printf("Test 4: %d\n", ft_strategy_flag("--bench"));

	printf("Test 5: %d\n", ft_strategy_flag("--mediumx"));
	return (0);
}

/*
EDGE CASES:
NULL and exact matches.

LEARNING CHECK:
1. Why match the entire flag?
2. Why separate bench from strategy?
3. What is the default ID?
4. How should conflicting flags be handled?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
