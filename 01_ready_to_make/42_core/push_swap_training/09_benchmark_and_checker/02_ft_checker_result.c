#include <stdio.h>

int	ft_checker_result(const int *a, int size_a, int size_b)
{
	
}

/*
GOAL:
Return 1 if A is strictly ascending and B empty; otherwise 0.

TODO:
1. Reject nonempty B.
2. Compare adjacent values in A.
3. Return the final status.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 0
Test 3: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_checker_result((int []){1, 2, 3}, 3, 0));

	printf("Test 2: %d\n", ft_checker_result((int []){1, 3, 2}, 3, 0));

	printf("Test 3: %d\n", ft_checker_result((int []){1, 2}, 2, 1));
	return (0);
}

/*
EDGE CASES:
Empty A and B, singleton, nonempty B.

LEARNING CHECK:
1. Why inspect B?
2. What if A is sorted but missing values?
3. What does KO mean?
4. How does this finish checker?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
