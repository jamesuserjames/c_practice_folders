#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_write_char.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_write_char(char c)
{
	
}

/*
GOAL:
Write a single byte to stdout using write(1, &c, 1).

TODO:
1. Identify the values provided by each test and what the result means.
2. Save and return the result of write; do not assume it always succeeds.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [A] (return: 1)
Test 2: [0] (return: 1)
Test 3: [z] (return: 1)
Test 4: [!] (return: 1)
Test 5: [ ] (return: 1)
Test 6: [#] (return: 1)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_write_char('A');
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_write_char('0');
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_write_char('z');
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_write_char('!');
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_6(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_write_char(' ');
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_write_char('#');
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
1. What does c represent?
2. What does write return for one byte?
3. How do you recognize a failed write?
4. Why must %c contribute one byte to the total?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 01_ft_write_count.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_write_count(const char *str)
{
	
}

/*
GOAL:
Count the actual bytes emitted while writing a NUL-terminated string.

TODO:
1. Identify the values provided by each test and what the result means.
2. Loop through characters, write each one, accumulate successful byte
counts; propagate -1.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [Hi] (return: 2)
Test 2: [] (return: 0)
Test 3: [A] (return: 1)
Test 4: [42!] (return: 3)
Test 5: [hello] (return: 5)
Test 6: [a b] (return: 3)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_write_count("Hi");
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_write_count("");
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_write_count("A");
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_write_count("42!");
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_6(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_write_count("hello");
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_write_count("a b");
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
1. What marks the end of str?
2. How do you count emitted bytes?
3. What if str is empty or write fails?
4. Why is the count important for %s?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 02_ft_write_error.c <<'EOF'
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
EOF

cat > 03_ft_write_string.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_write_string(const char *str)
{
	
}

/*
GOAL:
Traverse a string and print all characters in order.

TODO:
1. Identify the values provided by each test and what the result means.
2. Advance until the NUL byte, write each character, and return total
bytes.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
write for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: [Hello] (return: 5)
Test 2: [] (return: 0)
Test 3: [A] (return: 1)
Test 4: [abc] (return: 3)
Test 5: [42] (return: 2)
Test 6: [some text] (return: 9)
*/

static void	test_cases_1_to_4(void)
{
	int		ret;

	printf("Test 1: [");
	fflush(stdout);
	ret = ft_write_string("Hello");
	printf("] (return: %d)\n", ret);

	printf("Test 2: [");
	fflush(stdout);
	ret = ft_write_string("");
	printf("] (return: %d)\n", ret);

	printf("Test 3: [");
	fflush(stdout);
	ret = ft_write_string("A");
	printf("] (return: %d)\n", ret);

	printf("Test 4: [");
	fflush(stdout);
	ret = ft_write_string("abc");
	printf("] (return: %d)\n", ret);
}

static void	test_cases_5_to_6(void)
{
	int		ret;

	printf("Test 5: [");
	fflush(stdout);
	ret = ft_write_string("42");
	printf("] (return: %d)\n", ret);

	printf("Test 6: [");
	fflush(stdout);
	ret = ft_write_string("some text");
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
1. What does str point to?
2. How do you traverse the string?
3. What happens for an empty string?
4. How does this help implement %s?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 04_ft_join_counts.c <<'EOF'
#include <unistd.h>
#include <stdlib.h>
#include <stdarg.h>
#include <limits.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

int	ft_join_counts(int first, int second)
{
	
}

/*
GOAL:
Combine byte counts from successive operations; a negative result means
failure.

TODO:
1. Identify the values provided by each test and what the result means.
2. If either result is -1, return -1; otherwise return their sum.
3. Implement the function using only permitted operations.
4. Compare all test results with the output below.
None for the implementation; printf/fflush are test-only.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 3
Test 3: 8
Test 4: -1
Test 5: -1
Test 6: 120
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_join_counts(0, 0));

	printf("Test 2: %d\n", ft_join_counts(1, 2));

	printf("Test 3: %d\n", ft_join_counts(3, 5));

	printf("Test 4: %d\n", ft_join_counts(10, -1));

	printf("Test 5: %d\n", ft_join_counts(-1, 7));

	printf("Test 6: %d\n", ft_join_counts(100, 20));
	return (0);
}

/*
EDGE CASES:
Both zero, one failure, both successes.

LEARNING CHECK:
1. What do first and second represent?
2. How are successful counts combined?
3. What if either count is -1?
4. Why must printf propagate errors?

NOTE:
The function is intentionally empty. Implement it yourself.
Complete the implementation before running the tests.
Matching tests is useful evidence, not proof of full correctness.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
