#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_write_error(int fd, char c)
{
	
}

/*
GOAL:
Observe both successful writes and invalid file descriptors.

TODO:
1. Identify the values provided by each test and what the result means.
2. Call write(fd, &c, 1); return its result without discarding errors.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [A] (return: 1)
Test 2: [] (return: -1)
Test 3: [!] (return: 1)
Test 4: [] (return: -1)
Test 5: [0] (return: 1)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_write_error(1, 'A');
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_write_error(-1, 'B');
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_write_error(1, '!');
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_write_error(-1, 'X');
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_5(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_write_error(1, '0');
	printf("] (return: %d)\n", ret);
}

int	main(void)
{
	test_cases_1_to_4();
	test_cases_5_to_5();
	return (0);
}

/*
EDGE CASES:
fd=-1 deliberately fails; fd=1 should print one byte.

LEARNING CHECK:
1. What does fd identify?
2. How does write signal failure?
3. What happens with fd -1?
4. How should printf propagate a write failure?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
