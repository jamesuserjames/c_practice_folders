#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_pointer_width.c <<'EOF'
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
EOF

cat > 01_ft_print_address_digits.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_address_digits(unsigned long address)
{
	
}

/*
GOAL:
Print the hexadecimal digits of an address value without the 0x prefix.

TODO:
1. Identify the values provided by each test and what the result means.
2. Convert the unsigned long value to lowercase hex.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [0] (return: 1)
Test 2: [1] (return: 1)
Test 3: [f] (return: 1)
Test 4: [10] (return: 2)
Test 5: [ff] (return: 2)
Test 6: [1000] (return: 4)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_address_digits(0UL);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_address_digits(1UL);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_address_digits(15UL);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_address_digits(16UL);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_6(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_address_digits(255UL);
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_print_address_digits(4096UL);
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
Zero, boundary values, and output errors where applicable.

LEARNING CHECK:
1. What does the address value represent?
2. How are its hexadecimal digits extracted?
3. How is zero printed without a prefix?
4. How does this help implement %p?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 02_ft_print_pointer.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_pointer(void *ptr)
{
	
}

/*
GOAL:
Implement the explicitly chosen NULL pointer representation (nil).

TODO:
1. Identify the values provided by each test and what the result means.
2. Check NULL and emit (nil); for non-NULL pointers print 0x followed by
hexadecimal address.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [(nil)] (return: 5)
Test 2: [(nil)] (return: 5)
Test 3: [(nil)] (return: 5)
Test 4: [(nil)] (return: 5)
Test 5: [(nil)] (return: 5)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_pointer(NULL);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_pointer(NULL);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_pointer(NULL);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_pointer(NULL);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_5(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_pointer(NULL);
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
Non-NULL pointer text depends on runtime address, so exact-output tests use NULL only.

LEARNING CHECK:
1. What can the pointer parameter represent?
2. What literal is required for NULL?
3. How many bytes does (nil) contain?
4. How does this exercise relate to %p?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
This drill uses (nil) by choice, independently of system printf.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
