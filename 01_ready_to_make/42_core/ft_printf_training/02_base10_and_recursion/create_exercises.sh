#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_count_digits.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_count_digits(unsigned int n)
{
	
}

/*
GOAL:
Count base-10 digits, including one digit for zero.

TODO:
1. Identify the values provided by each test and what the result means.
2. Divide by 10 until the magnitude fits one digit.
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
Test 7: 10
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_count_digits(0));

	printf("Test 2: %d\n", ft_count_digits(1));

	printf("Test 3: %d\n", ft_count_digits(9));

	printf("Test 4: %d\n", ft_count_digits(10));

	printf("Test 5: %d\n", ft_count_digits(99));

	printf("Test 6: %d\n", ft_count_digits(100));

	printf("Test 7: %d\n", ft_count_digits(4294967295U));
	return (0);
}

/*
EDGE CASES:
Zero, boundary values, and invalid inputs where applicable.

LEARNING CHECK:
1. What is the range of n?
2. How does division by ten affect digit count?
3. Why does zero have one digit?
4. How can digit counts help printf?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
The listed integer boundary values assume 32-bit int.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 01_ft_last_digit.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

char	ft_last_digit(unsigned int n)
{
	
}

/*
GOAL:
Convert the last decimal digit into its ASCII character.

TODO:
1. Identify the values provided by each test and what the result means.
2. Use remainder modulo 10, then add the character code for zero.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 1
Test 3: 9
Test 4: 0
Test 5: 2
Test 6: 9
*/

int	main(void)
{
	printf("Test 1: %c\n", ft_last_digit(0));

	printf("Test 2: %c\n", ft_last_digit(1));

	printf("Test 3: %c\n", ft_last_digit(9));

	printf("Test 4: %c\n", ft_last_digit(10));

	printf("Test 5: %c\n", ft_last_digit(42));

	printf("Test 6: %c\n", ft_last_digit(1239));
	return (0);
}

/*
EDGE CASES:
Zero, boundary values, and invalid inputs where applicable.

LEARNING CHECK:
1. What does n represent?
2. What does the remainder by ten yield?
3. What is the last digit of a multiple of ten?
4. How does this help decimal output?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 02_ft_print_digits_recursive.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_digits_recursive(unsigned int n)
{
	
}

/*
GOAL:
Print decimal digits in left-to-right order by recursion.

TODO:
1. Identify the values provided by each test and what the result means.
2. Recurse on n / 10 before printing the final digit; add each successful
return count.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [0] (return: 1)
Test 2: [5] (return: 1)
Test 3: [10] (return: 2)
Test 4: [123] (return: 3)
Test 5: [1000] (return: 4)
Test 6: [4294967295] (return: 10)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_digits_recursive(0);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_digits_recursive(5);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_digits_recursive(10);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_digits_recursive(123);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_6(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_digits_recursive(1000);
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_print_digits_recursive(4294967295U);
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
1. What does n represent?
2. Why must higher digits be printed first?
3. How does a recursive write failure propagate?
4. How does this help %u?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 03_ft_print_negative.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_negative(int n)
{
	
}

/*
GOAL:
Print negative int values safely, including INT_MIN.

TODO:
1. Identify the values provided by each test and what the result means.
2. Convert to a wider signed type before negating, then print the minus
sign and magnitude.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [-1] (return: 2)
Test 2: [-9] (return: 2)
Test 3: [-10] (return: 3)
Test 4: [-42] (return: 3)
Test 5: [-2147483648] (return: 11)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_negative(-1);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_negative(-9);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_negative(-10);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_negative(-42);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_5(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_negative(-2147483647 - 1);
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
The input contract is negative int values only.

LEARNING CHECK:
1. Why is n signed?
2. How is the minus sign counted?
3. Why is INT_MIN special?
4. How does this help %d?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
The listed integer boundary values assume 32-bit int.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 04_ft_print_signed.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_signed(int n)
{
	
}

/*
GOAL:
Format signed decimal integers as required for %d and %i.

TODO:
1. Identify the values provided by each test and what the result means.
2. Handle a minus sign then print magnitude as decimal digits; sum write
counts.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [0] (return: 1)
Test 2: [1] (return: 1)
Test 3: [-1] (return: 2)
Test 4: [42] (return: 2)
Test 5: [-42] (return: 3)
Test 6: [2147483647] (return: 10)
Test 7: [-2147483648] (return: 11)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_signed(0);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_signed(1);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_signed(-1);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_signed(42);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_7(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_signed(-42);
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_print_signed(2147483647);
	printf("] (return: %d)\n", ret);

	printf("Test 7: [");
	fflush(stdout);
	ret = ft_print_signed(-2147483647 - 1);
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
1. What values can n represent?
2. When is a minus sign needed?
3. How can INT_MIN be handled safely?
4. Why do %d and %i share logic?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
The listed integer boundary values assume 32-bit int.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 05_ft_print_unsigned.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_unsigned(unsigned int n)
{
	
}

/*
GOAL:
Format unsigned integers in decimal for %u.

TODO:
1. Identify the values provided by each test and what the result means.
2. Do not use signed negation; repeatedly divide the unsigned number by
ten.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [0] (return: 1)
Test 2: [9] (return: 1)
Test 3: [10] (return: 2)
Test 4: [42] (return: 2)
Test 5: [123456] (return: 6)
Test 6: [4294967295] (return: 10)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_unsigned(0U);
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_unsigned(9U);
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_unsigned(10U);
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_unsigned(42U);
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_6(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_unsigned(123456U);
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_print_unsigned(4294967295U);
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
1. Why is n unsigned?
2. How are decimal digits extracted?
3. How many digits does UINT_MAX have on 32-bit unsigned int?
4. How does this implement %u?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
The listed integer boundary values assume 32-bit int.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
