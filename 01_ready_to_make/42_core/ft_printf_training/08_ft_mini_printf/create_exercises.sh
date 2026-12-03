#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_mini_printf.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_mini_printf(const char *format, ...)
{
	
}

/*
GOAL:
Integrate parsing and variadic extraction for literals, %c, %s, %d and
%%.

TODO:
1. Identify the values provided by each test and what the result means.
2. Walk format: print literal characters, dispatch the supported
conversion, sum bytes, propagate errors.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.
Use the stdarg macros required by this variadic exercise.

EXPECTED OUTPUT:
Test 1: [Hi] (return: 2)
Test 2: [A] (return: 1)
Test 3: [cat] (return: 3)
Test 4: [-42] (return: 3)
Test 5: [x=7!] (return: 4)
Test 6: [%] (return: 1)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_mini_printf("Hi");
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_mini_printf("%c", 'A');
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_mini_printf("%s", "cat");
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_mini_printf("%d", -42);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_6(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_mini_printf("x=%d!", 7);
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_mini_printf("%%");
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
Only the listed subset is required in this drill.

LEARNING CHECK:
1. What does format describe?
2. How do literals and conversions differ?
3. Why does %% not consume an argument?
4. How do you combine counts and propagate errors?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
