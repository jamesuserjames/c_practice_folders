#include <stdio.h>

int	ft_is_integer(const char *text)
{
	
}

/*
GOAL:
Recognize a signed decimal integer token (syntax only).

TODO:
1. Reject empty strings and NULL.
2. Skip one optional sign.
3. Require at least one digit and reject other characters.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 0
Test 3: 0
Test 4: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_is_integer("-42"));

	printf("Test 2: %d\n", ft_is_integer("+"));

	printf("Test 3: %d\n", ft_is_integer("12x"));

	printf("Test 4: %d\n", ft_is_integer(NULL));
	return (0);
}

/*
EDGE CASES:
Signs, empty strings, whitespace and NULL.

LEARNING CHECK:
1. Why separate syntax from range?
2. Can a sign be a number?
3. Should spaces inside a token pass?
4. Where is this used in parsing?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
