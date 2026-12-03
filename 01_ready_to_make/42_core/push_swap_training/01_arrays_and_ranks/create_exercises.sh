#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_has_duplicate.c <<'EOF'
#include <stdio.h>

int	ft_has_duplicate(const int *values, int size)
{
	
}

/*
GOAL:
Detect repeated values in an array; return 1 for duplicates, otherwise 0.

TODO:
1. Compare distinct positions.
2. Return early on equality.
3. Handle sizes zero and one.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 0
Test 3: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_has_duplicate((int []){3, -1, 3}, 3));

	printf("Test 2: %d\n", ft_has_duplicate((int []){3, -1, 0}, 3));

	printf("Test 3: %d\n", ft_has_duplicate(NULL, 0));
	return (0);
}

/*
EDGE CASES:
Negative values and duplicates far apart.

LEARNING CHECK:
1. Why start the inner scan after i?
2. What is the comparison complexity?
3. Can zero appear twice?
4. Why reject duplicates before ranking?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 01_ft_is_sorted.c <<'EOF'
#include <stdio.h>

int	ft_is_sorted(const int *values, int size)
{
	
}

/*
GOAL:
Return 1 if values are strictly ascending; empty and single arrays are sorted.

TODO:
1. Compare each adjacent pair.
2. Stop on a non-increasing pair.
3. Return 1 if no violation exists.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 0
Test 3: 1
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_is_sorted((int []){-3, 0, 4}, 3));

	printf("Test 2: %d\n", ft_is_sorted((int []){2, 1, 3}, 3));

	printf("Test 3: %d\n", ft_is_sorted(NULL, 0));
	return (0);
}

/*
EDGE CASES:
Empty input, equal neighbors and reversed input.

LEARNING CHECK:
1. Why only adjacent pairs?
2. What about duplicates?
3. What is the worst comparison count?
4. Why check before emitting moves?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 02_ft_min_index.c <<'EOF'
#include <stdio.h>

int	ft_min_index(const int *values, int size)
{
	
}

/*
GOAL:
Return the index of the smallest value, or -1 for an empty array.

TODO:
1. Handle empty input.
2. Track the best index.
3. Compare every remaining value.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 0
Test 3: -1
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_min_index((int []){5, -2, 9}, 3));

	printf("Test 2: %d\n", ft_min_index((int []){8}, 1));

	printf("Test 3: %d\n", ft_min_index(NULL, 0));
	return (0);
}

/*
EDGE CASES:
Minimum at either endpoint, negative values.

LEARNING CHECK:
1. Why return an index?
2. Why initialize from the first element?
3. What if size is zero?
4. How does this support extraction?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 03_ft_rank.c <<'EOF'
#include <stdio.h>

int	ft_rank(const int *values, int size, int value)
{
	
}

/*
GOAL:
Return how many input values are strictly smaller than value.

TODO:
1. Start a counter at zero.
2. Scan the array.
3. Count smaller values without subtracting integers.

EXPECTED OUTPUT:
Test 1: 2
Test 2: 0
Test 3: 1
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_rank((int []){40, -8, 2}, 3, 40));

	printf("Test 2: %d\n", ft_rank((int []){40, -8, 2}, 3, -8));

	printf("Test 3: %d\n", ft_rank((int []){40, -8, 2}, 3, 2));
	return (0);
}

/*
EDGE CASES:
INT_MIN and INT_MAX; input must be unique for unique ranks.

LEARNING CHECK:
1. Why ranks start at zero?
2. Why do negatives no longer matter?
3. Why avoid subtraction?
4. How does radix use ranks?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 04_ft_rotation_cost.c <<'EOF'
#include <stdio.h>

int	ft_rotation_cost(int index, int size)
{
	
}

/*
GOAL:
Return signed shortest rotation count; positive is ra, negative is rra; ties favor ra.

TODO:
1. Validate the index (return 0 if invalid).
2. Compare forward and backward distances.
3. Return the signed cheaper distance.

EXPECTED OUTPUT:
Test 1: 2
Test 2: -1
Test 3: 3
Test 4: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_rotation_cost(2, 7));

	printf("Test 2: %d\n", ft_rotation_cost(6, 7));

	printf("Test 3: %d\n", ft_rotation_cost(3, 6));

	printf("Test 4: %d\n", ft_rotation_cost(0, 0));
	return (0);
}

/*
EDGE CASES:
Index zero, invalid index and ties.

LEARNING CHECK:
1. Why is the reverse distance size-index?
2. What does the sign mean?
3. What happens in a one-element stack?
4. How does this reduce operations?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
