#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_pointer_width(void)
{
	
}

/*
GOAL:
Report the number of bits in a pointer on this machine.

TODO:
1. Identify the values provided by each test and what the result means.
2. Calculate sizeof(void *) * 8; return the width as int.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 64
Test 2: 64
Test 3: 64
Test 4: 64
Test 5: 64
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_pointer_width());

	printf("Test 2: %d\n", ft_pointer_width());

	printf("Test 3: %d\n", ft_pointer_width());

	printf("Test 4: %d\n", ft_pointer_width());

	printf("Test 5: %d\n", ft_pointer_width());
	return (0);
}

/*
EDGE CASES:
Usually 64 bits on modern macOS; tests calculate expected value dynamically.

LEARNING CHECK:
1. Why are there no parameters?
2. What does sizeof a pointer measure?
3. Why might the result differ on another machine?
4. Why does pointer width matter for %p?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
The listed results assume a 64-bit pointer.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
