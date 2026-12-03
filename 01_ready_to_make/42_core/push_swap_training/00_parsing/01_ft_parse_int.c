#include <stdio.h>
#include <limits.h>

int	ft_parse_int(const char *text, int *out)
{
	
}

/*
GOAL:
Return 1 and store a valid int, otherwise return 0 without changing out.

TODO:
1. Validate syntax.
2. Accumulate digits with a pre-overflow check.
3. Handle INT_MIN without negating it as int.
4. Store only on success.

EXPECTED OUTPUT:
Test 1: 1 [-2147483648]
Test 2: 0 [7]
Test 3: 1 [42]
*/

int	main(void)
{
	int	value;
	int	ret;

	value = 7;
	ret = ft_parse_int("-2147483648", &value);
	printf("Test 1: %d [%d]\n", ret, value);

	value = 7;
	ret = ft_parse_int("2147483648", &value);
	printf("Test 2: %d [%d]\n", ret, value);

	ret = ft_parse_int("+42", &value);
	printf("Test 3: %d [%d]\n", ret, value);
	return (0);
}

/*
EDGE CASES:
Assume 32-bit int for these examples; reject NULL output and malformed tokens.

LEARNING CHECK:
1. Why check before multiplying?
2. Why is INT_MIN special?
3. Why preserve out on failure?
4. How does this prevent invalid stacks?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
