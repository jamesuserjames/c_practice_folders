#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_strlen_local.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_strlen_local(const char *str)
{
	
}

/*
GOAL:
Count characters before the terminating NUL byte.

TODO:
1. Identify the values provided by each test and what the result means.
2. Use a counter and walk until str[index] == 0.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 5
Test 2: 0
Test 3: 1
Test 4: 2
Test 5: 5
Test 6: 6
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_strlen_local("hello"));

	printf("Test 2: %d\n", ft_strlen_local(""));

	printf("Test 3: %d\n", ft_strlen_local("a"));

	printf("Test 4: %d\n", ft_strlen_local("42"));

	printf("Test 5: %d\n", ft_strlen_local("a b c"));

	printf("Test 6: %d\n", ft_strlen_local("abcdef"));
	return (0);
}

/*
EDGE CASES:
Only valid NUL-terminated strings; no NULL unless specified.

LEARNING CHECK:
1. What does str point to?
2. What terminates the count?
3. What is the length of an empty string?
4. How can length help with %s?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 01_ft_print_nullable.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_nullable(char *str)
{
	
}

/*
GOAL:
Print a valid string, or the literal (null) for a NULL pointer.

TODO:
1. Identify the values provided by each test and what the result means.
2. Check NULL first, then emit the selected string; count printed bytes.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [abc] (return: 3)
Test 2: [(null)] (return: 6)
Test 3: [] (return: 0)
Test 4: [A] (return: 1)
Test 5: [(null)] (return: 6)
Test 6: [42] (return: 2)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_nullable("abc");
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_nullable(NULL);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_nullable("");
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_nullable("A");
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_6(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_nullable(NULL);
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_print_nullable("42");
	printf("] (return: %d)\n", ret);
}

int	main(void)
{
	test_cases_1_to_4();
	test_cases_5_to_6();
	return (0);
}

/*
EDGE CASES:
NULL is a pointer, distinct from an empty string.

LEARNING CHECK:
1. What can str contain?
2. What literal replaces NULL?
3. How does NULL differ from an empty string?
4. How does this help implement %s?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 02_ft_print_percent.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_percent(void)
{
	
}

/*
GOAL:
Print a literal percent symbol for %% conversion.

TODO:
1. Identify the values provided by each test and what the result means.
2. Write the percent character once and return the number of bytes written.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [%] (return: 1)
Test 2: [%] (return: 1)
Test 3: [%] (return: 1)
Test 4: [%] (return: 1)
Test 5: [%] (return: 1)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_percent();
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_percent();
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_percent();
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_percent();
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_5(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_percent();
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
Zero, boundary values, and output errors where applicable.

LEARNING CHECK:
1. Why does this function take no arguments?
2. How many bytes does a percent occupy?
3. What happens if write fails?
4. Why does %% consume no variadic argument?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
