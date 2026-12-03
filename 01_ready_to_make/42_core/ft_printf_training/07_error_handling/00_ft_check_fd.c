#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_check_fd(int fd)
{
	
}

/*
GOAL:
Determine whether write(fd, "", 0) succeeds on stdout or invalid fd.

TODO:
1. Identify the values provided by each test and what the result means.
2. Attempt a zero-length write to the supplied descriptor and return 1 on
success, -1 on failure.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 1
Test 2: -1
Test 3: 1
Test 4: -1
Test 5: 1
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_check_fd(1));

	printf("Test 2: %d\n", ft_check_fd(-1));

	printf("Test 3: %d\n", ft_check_fd(1));

	printf("Test 4: %d\n", ft_check_fd(-1));

	printf("Test 5: %d\n", ft_check_fd(1));
	return (0);
}

/*
EDGE CASES:
Only fd 1 and -1 are tested; some operating systems differ for other descriptors.

LEARNING CHECK:
1. What does fd represent?
2. What does a zero-length write test?
3. What happens with fd -1?
4. How might this help detect output errors?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
