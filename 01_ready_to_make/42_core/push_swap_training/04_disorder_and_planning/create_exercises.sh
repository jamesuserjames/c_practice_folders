#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_disorder.c <<'EOF'
#include <stdio.h>

double	ft_disorder(const int *values, int size)
{
	
}

/*
GOAL:
Compute inverted pairs divided by all pairs; return 0 for fewer than two values.

TODO:
1. Visit every pair i < j.
2. Count inversions and total pairs using a wide type.
3. Divide using floating point.

EXPECTED OUTPUT:
Test 1: 0.17
Test 2: 1.00
Test 3: 0.00
*/

int	main(void)
{
	printf("Test 1: %.2f\n", ft_disorder((int []){1, 3, 2, 4}, 4));

	printf("Test 2: %.2f\n", ft_disorder((int []){4, 3, 2, 1}, 4));

	printf("Test 3: %.2f\n", ft_disorder(NULL, 0));
	return (0);
}

/*
EDGE CASES:
Zero pairs, sorted input and large pair counts.

LEARNING CHECK:
1. Why count pairs not neighbors?
2. Why use floating division?
3. What is reverse disorder?
4. Why measure before moves?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 01_ft_adaptive_regime.c <<'EOF'
#include <stdio.h>

int	ft_adaptive_regime(double disorder)
{
	
}

/*
GOAL:
Map disorder below 0.2 to 0, below 0.5 to 1, otherwise 2.

TODO:
1. Test the lower threshold first.
2. Apply the inclusive medium boundary.
3. Return high for the remaining valid values.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 1
Test 3: 1
Test 4: 2
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_adaptive_regime(0.199));

	printf("Test 2: %d\n", ft_adaptive_regime(0.2));

	printf("Test 3: %d\n", ft_adaptive_regime(0.499));

	printf("Test 4: %d\n", ft_adaptive_regime(0.5));
	return (0);
}

/*
EDGE CASES:
Domain is [0,1]; exact boundary values matter.

LEARNING CHECK:
1. Why is 0.2 medium?
2. Why is 0.5 high?
3. What complexity is requested for each?
4. Does low disorder guarantee linear moves?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 02_ft_chunk_width.c <<'EOF'
#include <stdio.h>

int	ft_chunk_width(int size)
{
	
}

/*
GOAL:
Return ceil(sqrt(size)) for nonnegative size without math library calls.

TODO:
1. Handle zero.
2. Find the smallest integer width whose square covers size.
3. Avoid signed multiplication overflow.

EXPECTED OUTPUT:
Test 1: 10
Test 2: 11
Test 3: 0
Test 4: 23
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_chunk_width(100));

	printf("Test 2: %d\n", ft_chunk_width(101));

	printf("Test 3: %d\n", ft_chunk_width(0));

	printf("Test 4: %d\n", ft_chunk_width(500));
	return (0);
}

/*
EDGE CASES:
Perfect squares and INT_MAX.

LEARNING CHECK:
1. Why round up?
2. How avoid overflow?
3. How many chunks result?
4. Why use square-root sized chunks?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 03_ft_bit_count.c <<'EOF'
#include <stdio.h>

int	ft_bit_count(unsigned int max_rank)
{
	
}

/*
GOAL:
Return number of binary digits needed for the largest rank; zero needs zero passes.

TODO:
1. Initialize the bit counter.
2. Shift the rank right until zero.
3. Return the counter.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 3
Test 3: 7
Test 4: 9
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_bit_count(0));

	printf("Test 2: %d\n", ft_bit_count(7));

	printf("Test 3: %d\n", ft_bit_count(99));

	printf("Test 4: %d\n", ft_bit_count(499));
	return (0);
}

/*
EDGE CASES:
Zero and powers of two.

LEARNING CHECK:
1. Why unsigned?
2. What does shifting right do?
3. Why use largest rank?
4. How many radix passes are required?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 04_ft_combined_cost.c <<'EOF'
#include <stdio.h>

int	ft_combined_cost(int a, int b)
{
	
}

/*
GOAL:
Calculate rotation cost for signed rotation distances (small magnitudes).

TODO:
1. For same-direction rotations count the larger magnitude.
2. For opposite directions sum magnitudes.
3. Do not count the subsequent push.

EXPECTED OUTPUT:
Test 1: 5
Test 2: 5
Test 3: 8
Test 4: 2
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_combined_cost(3, 5));

	printf("Test 2: %d\n", ft_combined_cost(-3, -5));

	printf("Test 3: %d\n", ft_combined_cost(3, -5));

	printf("Test 4: %d\n", ft_combined_cost(0, -2));
	return (0);
}

/*
EDGE CASES:
Zero and opposite signs; inputs exclude INT_MIN and overflow.

LEARNING CHECK:
1. Why max for matching signs?
2. Which operation combines forward rotations?
3. Why opposite directions cannot combine?
4. How can this improve insertion?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
