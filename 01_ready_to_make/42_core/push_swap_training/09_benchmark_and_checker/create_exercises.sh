#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_count_op.c <<'EOF'
#include <stdio.h>

typedef struct s_bench
{
	unsigned int	count[11];
	unsigned int	total;
}	t_bench;

void	ft_count_op(t_bench *bench, int op)
{
	
}

/*
GOAL:
Increment one operation counter and total for IDs 0 through 10; ignore invalid IDs.

TODO:
1. Validate the ID.
2. Increment its counter.
3. Increment total once, including combined operations.

EXPECTED OUTPUT:
Test 1: 3 2 1
Test 2: 3
*/

int	main(void)
{
	t_bench	bench = { { 0 }, 0 };

	ft_count_op(&bench, 0);
	ft_count_op(&bench, 0);
	ft_count_op(&bench, 8);
	printf("Test 1: %u %u %u\n", bench.total,
		bench.count[0], bench.count[8]);

	ft_count_op(&bench, -1);
	printf("Test 2: %u\n", bench.total);
	return (0);
}

/*
EDGE CASES:
Invalid operation ID; combined operation is counted once.

LEARNING CHECK:
1. Why separate per-op counters?
2. Why count rr once?
3. When should counters reset?
4. Which stream prints benchmark data?

NOTE:
The function is intentionally empty. Implement it yourself.
Run after implementation to compare the resulting state.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 01_ft_decode_op.c <<'EOF'
#include <stdio.h>

int	ft_decode_op(const char *line)
{
	
}

/*
GOAL:
Decode exact newline-terminated instructions in order sa,sb,ss,pa,pb,ra,rb,rr,rra,rrb,rrr as 0..10; return -1 otherwise.

TODO:
1. Compare complete strings including newline.
2. Distinguish rr from rrr.
3. Reject malformed or unknown lines.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 10
Test 3: -1
Test 4: -1
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_decode_op("sa\n"));

	printf("Test 2: %d\n", ft_decode_op("rrr\n"));

	printf("Test 3: %d\n", ft_decode_op("rr"));

	printf("Test 4: %d\n", ft_decode_op("pb \n"));
	return (0);
}

/*
EDGE CASES:
Empty lines, missing newline, extra spaces and unknown operations.

LEARNING CHECK:
1. Why require newline?
2. Why exact matching?
3. What is the difference between rr and rrr?
4. What should checker print on invalid input?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 02_ft_checker_result.c <<'EOF'
#include <stdio.h>

int	ft_checker_result(const int *a, int size_a, int size_b)
{
	
}

/*
GOAL:
Return 1 if A is strictly ascending and B empty; otherwise 0.

TODO:
1. Reject nonempty B.
2. Compare adjacent values in A.
3. Return the final status.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 0
Test 3: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_checker_result((int []){1, 2, 3}, 3, 0));

	printf("Test 2: %d\n", ft_checker_result((int []){1, 3, 2}, 3, 0));

	printf("Test 3: %d\n", ft_checker_result((int []){1, 2}, 2, 1));
	return (0);
}

/*
EDGE CASES:
Empty A and B, singleton, nonempty B.

LEARNING CHECK:
1. Why inspect B?
2. What if A is sorted but missing values?
3. What does KO mean?
4. How does this finish checker?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
