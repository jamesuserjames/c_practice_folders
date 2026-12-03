#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_get_first_int.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_get_first_int(int count, ...)
{
	
}

/*
GOAL:
Read the first integer from a variadic argument list.

TODO:
1. Identify the values provided by each test and what the result means.
2. Use va_start, va_arg(args, int), va_end; count is at least 1.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.
Use the stdarg macros required by this variadic exercise.

EXPECTED OUTPUT:
Test 1: 42
Test 2: -7
Test 3: 10
Test 4: 0
Test 5: 2147483647
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_get_first_int(1, 42));

	printf("Test 2: %d\n", ft_get_first_int(1, -7));

	printf("Test 3: %d\n", ft_get_first_int(3, 10, 20, 30));

	printf("Test 4: %d\n", ft_get_first_int(2, 0, 9));

	printf("Test 5: %d\n", ft_get_first_int(1, 2147483647));
	return (0);
}

/*
EDGE CASES:
Never read when no variadic argument was supplied.

LEARNING CHECK:
1. What does count describe?
2. How do you access the first variadic int?
3. Why must an argument actually exist?
4. How does va_arg help printf?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
The listed integer boundary values assume 32-bit int.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 01_ft_sum_ints.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_sum_ints(int count, ...)
{
	
}

/*
GOAL:
Sum exactly count variadic int values, including count zero.

TODO:
1. Identify the values provided by each test and what the result means.
2. Initialize accumulator to zero and call va_arg exactly count times.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.
Use the stdarg macros required by this variadic exercise.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 42
Test 3: 30
Test 4: 25
Test 5: 10
Test 6: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_sum_ints(0));

	printf("Test 2: %d\n", ft_sum_ints(1, 42));

	printf("Test 3: %d\n", ft_sum_ints(2, 10, 20));

	printf("Test 4: %d\n", ft_sum_ints(3, -5, 10, 20));

	printf("Test 5: %d\n", ft_sum_ints(4, 1, 2, 3, 4));

	printf("Test 6: %d\n", ft_sum_ints(3, 0, 0, 0));
	return (0);
}

/*
EDGE CASES:
Never request more arguments than actually provided.

LEARNING CHECK:
1. What does count specify?
2. How do you retrieve each integer?
3. What happens when count is zero?
4. How does this practice variadic traversal?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 02_ft_read_types.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_read_types(char type, ...)
{
	
}

/*
GOAL:
Read an int for d or a promoted char (int) for c; return its numeric
value.

TODO:
1. Identify the values provided by each test and what the result means.
2. Use va_arg(args, int) for both cases; char arguments undergo default
promotion.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.
Use the stdarg macros required by this variadic exercise.

EXPECTED OUTPUT:
Test 1: 42
Test 2: -7
Test 3: 65
Test 4: 122
Test 5: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_read_types('d', 42));

	printf("Test 2: %d\n", ft_read_types('d', -7));

	printf("Test 3: %d\n", ft_read_types('c', 'A'));

	printf("Test 4: %d\n", ft_read_types('c', 'z'));

	printf("Test 5: %d\n", ft_read_types('d', 0));
	return (0);
}

/*
EDGE CASES:
Contract supports only d and c; do not try va_arg(args, char).

LEARNING CHECK:
1. What does type select?
2. Why are chars retrieved as int?
3. What happens with a negative integer?
4. How does this help dispatch conversions?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 03_ft_print_2_strings.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_print_2_strings(int count, ...)
{
	
}

/*
GOAL:
Read exactly two string pointers using va_arg and print consecutively.

TODO:
1. Identify the values provided by each test and what the result means.
2. Use va_start/va_arg twice/va_end; count is always two; return printed
bytes.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.
Use the stdarg macros required by this variadic exercise.

EXPECTED OUTPUT:
Test 1: [abcd] (return: 4)
Test 2: [X] (return: 1)
Test 3: [hello!] (return: 6)
Test 4: [AB] (return: 2)
Test 5: [1234] (return: 4)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_print_2_strings(2, "ab", "cd");
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_print_2_strings(2, "", "X");
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_print_2_strings(2, "hello", "!");
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_print_2_strings(2, "A", "B");
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_5(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_print_2_strings(2, "12", "34");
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
Test strings are valid, non-NULL, and NUL-terminated.

LEARNING CHECK:
1. What does count represent in this drill?
2. What type is retrieved for each string?
3. What if one string is empty?
4. How does this help variadic %s output?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
