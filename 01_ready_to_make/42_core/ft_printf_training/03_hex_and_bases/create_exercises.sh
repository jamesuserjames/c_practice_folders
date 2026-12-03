#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_hex_digit.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

char	ft_hex_digit(unsigned int digit, char format)
{
	
}

/*
GOAL:
Map values 0..15 to lowercase or uppercase hex characters.

TODO:
1. Identify the values provided by each test and what the result means.
2. Use digit tables or conditionals; never confuse numeric 10 with the
character a.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 9
Test 3: a
Test 4: f
Test 5: A
Test 6: F
Test 7: e
*/

int	main(void)
{
	printf("Test 1: %c\n", ft_hex_digit(0, 'x'));

	printf("Test 2: %c\n", ft_hex_digit(9, 'x'));

	printf("Test 3: %c\n", ft_hex_digit(10, 'x'));

	printf("Test 4: %c\n", ft_hex_digit(15, 'x'));

	printf("Test 5: %c\n", ft_hex_digit(10, 'X'));

	printf("Test 6: %c\n", ft_hex_digit(15, 'X'));

	printf("Test 7: %c\n", ft_hex_digit(14, 'x'));
	return (0);
}

/*
EDGE CASES:
Only digit values 0..15 and formats x/X are in scope.

LEARNING CHECK:
1. What range is valid for the digit?
2. How does the case selector affect the alphabet?
3. What happens at the transition from 9 to 10?
4. How does this help %x and %X?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 01_ft_hex_count.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_hex_count(unsigned int n)
{
	
}

/*
GOAL:
Count the base-16 digits needed for an unsigned number.

TODO:
1. Identify the values provided by each test and what the result means.
2. Divide by sixteen until the remaining value is below sixteen.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 1
Test 3: 1
Test 4: 2
Test 5: 2
Test 6: 3
Test 7: 8
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_hex_count(0U));

	printf("Test 2: %d\n", ft_hex_count(1U));

	printf("Test 3: %d\n", ft_hex_count(15U));

	printf("Test 4: %d\n", ft_hex_count(16U));

	printf("Test 5: %d\n", ft_hex_count(255U));

	printf("Test 6: %d\n", ft_hex_count(256U));

	printf("Test 7: %d\n", ft_hex_count(4294967295U));
	return (0);
}

/*
EDGE CASES:
Zero, boundary values, and invalid inputs where applicable.

LEARNING CHECK:
1. What does n represent?
2. How does division by 16 affect the digit count?
3. Why does zero need one digit?
4. How does this help hexadecimal output?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
The listed integer boundary values assume 32-bit int.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 02_ft_print_hex_lower.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_hex_lower(unsigned int n)
{
	
}

/*
GOAL:
Convert unsigned int to lowercase hexadecimal for %x.

TODO:
1. Identify the values provided by each test and what the result means.
2. Divide by 16 and print 0..9 then a..f.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [0] (return: 1)
Test 2: [9] (return: 1)
Test 3: [a] (return: 1)
Test 4: [f] (return: 1)
Test 5: [10] (return: 2)
Test 6: [ff] (return: 2)
Test 7: [ffffffff] (return: 8)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_hex_lower(0U);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_hex_lower(9U);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_hex_lower(10U);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_hex_lower(15U);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_7(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_hex_lower(16U);
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_print_hex_lower(255U);
	printf("] (return: %d)\n", ret);

	printf("Test 7: [");
	fflush(stdout);
	ret = ft_print_hex_lower(4294967295U);
	printf("] (return: %d)\n", ret);
}

int	main(void)
{
	test_cases_1_to_4();
	test_cases_5_to_7();
	return (0);
}

/*
EDGE CASES:
Zero, boundary values, and output errors where applicable.

LEARNING CHECK:
1. Why is n unsigned?
2. Which alphabet is used?
3. How does the output change at 16?
4. How does this implement %x?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
The listed integer boundary values assume 32-bit int.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 03_ft_print_hex_upper.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_hex_upper(unsigned int n)
{
	
}

/*
GOAL:
Convert unsigned int to uppercase hexadecimal for %X.

TODO:
1. Identify the values provided by each test and what the result means.
2. Use digits 0123456789ABCDEF.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [0] (return: 1)
Test 2: [9] (return: 1)
Test 3: [A] (return: 1)
Test 4: [F] (return: 1)
Test 5: [10] (return: 2)
Test 6: [FF] (return: 2)
Test 7: [FFFFFFFF] (return: 8)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_hex_upper(0U);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_hex_upper(9U);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_hex_upper(10U);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_hex_upper(15U);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_7(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_hex_upper(16U);
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_print_hex_upper(255U);
	printf("] (return: %d)\n", ret);

	printf("Test 7: [");
	fflush(stdout);
	ret = ft_print_hex_upper(4294967295U);
	printf("] (return: %d)\n", ret);
}

int	main(void)
{
	test_cases_1_to_4();
	test_cases_5_to_7();
	return (0);
}

/*
EDGE CASES:
Zero, boundary values, and output errors where applicable.

LEARNING CHECK:
1. Why is n unsigned?
2. Which alphabet is used?
3. How does the output change at 16?
4. How does this implement %X?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
The listed integer boundary values assume 32-bit int.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 04_ft_print_base.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_base(unsigned long n, const char *digits, unsigned int base)
{
	
}

/*
GOAL:
Print unsigned numbers using a supplied digit alphabet and base.

TODO:
1. Identify the values provided by each test and what the result means.
2. Repeated division and remainder select a character from digits; recurse
before emitting it.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [0] (return: 1)
Test 2: [101] (return: 3)
Test 3: [f] (return: 1)
Test 4: [10] (return: 2)
Test 5: [FF] (return: 2)
Test 6: [42] (return: 2)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_base(0UL, "01", 2);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_base(5UL, "01", 2);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_base(15UL, "0123456789abcdef", 16);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_base(16UL, "0123456789abcdef", 16);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_6(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_base(255UL, "0123456789ABCDEF", 16);
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_print_base(42UL, "0123456789", 10);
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
Assume valid bases 2..16 and matching digit alphabet.

LEARNING CHECK:
1. What do the number, alphabet and base represent?
2. How do division and remainder select digits?
3. How should zero be represented?
4. How can this unify numeric conversions?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
