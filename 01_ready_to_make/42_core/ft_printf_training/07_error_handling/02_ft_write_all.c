#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_write_all(int fd, const char *str, int len)
{
	
}

/*
GOAL:
Write exactly len bytes even if write performs a partial transfer.

TODO:
1. Identify the values provided by each test and what the result means.
2. Repeat write until all bytes are written; handle 0 or -1 and accumulate
counts.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [Hello] (return: 5)
Test 2: [abc] (return: 3)
Test 3: [] (return: 0)
Test 4: [XY] (return: 2)
Test 5: [1234] (return: 4)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_write_all(1, "Hello", 5);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_write_all(1, "abcdef", 3);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_write_all(1, "", 0);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_write_all(1, "XY", 2);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_5(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_write_all(1, "123456", 4);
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
Test cases use fd=1; write is allowed to complete in multiple calls.

LEARNING CHECK:
1. What do fd, str and len represent?
2. Why might write transfer fewer bytes than requested?
3. What happens when len is zero?
4. How does this help reliable output?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
