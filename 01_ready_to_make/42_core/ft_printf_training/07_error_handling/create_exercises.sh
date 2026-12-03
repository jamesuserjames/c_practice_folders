#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_check_fd.c <<'EOF'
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
EOF

cat > 01_ft_safe_add.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_safe_add(int count, int ret)
{
	
}

/*
GOAL:
Accumulate successful byte counts, propagating write errors.

TODO:
1. Identify the values provided by each test and what the result means.
2. If count or ret equals -1, return -1; otherwise return the sum.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 5
Test 3: 10
Test 4: -1
Test 5: -1
Test 6: 120
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_safe_add(0, 1));

	printf("Test 2: %d\n", ft_safe_add(3, 2));

	printf("Test 3: %d\n", ft_safe_add(10, 0));

	printf("Test 4: %d\n", ft_safe_add(-1, 2));

	printf("Test 5: %d\n", ft_safe_add(4, -1));

	printf("Test 6: %d\n", ft_safe_add(100, 20));
	return (0);
}

/*
EDGE CASES:
Assume the sum is within the int range.

LEARNING CHECK:
1. What do count and ret represent?
2. When can the values be added?
3. What if either value is -1?
4. How does this preserve printf error propagation?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 02_ft_write_all.c <<'EOF'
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
EOF

echo "Exercises reset successfully!"
