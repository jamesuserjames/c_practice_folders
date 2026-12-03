#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")" || exit 1

cat > 00_ft_is_integer.c <<'EOF'
#include <stdio.h>

int	ft_is_integer(const char *text)
{
	
}

/*
GOAL:
Recognize a signed decimal integer token (syntax only).

TODO:
1. Reject empty strings and NULL.
2. Skip one optional sign.
3. Require at least one digit and reject other characters.

EXPECTED OUTPUT:
Test 1: 1
Test 2: 0
Test 3: 0
Test 4: 0
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_is_integer("-42"));

	printf("Test 2: %d\n", ft_is_integer("+"));

	printf("Test 3: %d\n", ft_is_integer("12x"));

	printf("Test 4: %d\n", ft_is_integer(NULL));
	return (0);
}

/*
EDGE CASES:
Signs, empty strings, whitespace and NULL.

LEARNING CHECK:
1. Why separate syntax from range?
2. Can a sign be a number?
3. Should spaces inside a token pass?
4. Where is this used in parsing?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 01_ft_parse_int.c <<'EOF'
#include <stdio.h>
#include <limits.h>

int	ft_parse_int(const char *text, int *out)
{
	
}

/*
GOAL:
Return 1 and store a valid int, otherwise return 0 without changing out.

TODO:
1. Validate syntax.
2. Accumulate digits with a pre-overflow check.
3. Handle INT_MIN without negating it as int.
4. Store only on success.

EXPECTED OUTPUT:
Test 1: 1 [-2147483648]
Test 2: 0 [7]
Test 3: 1 [42]
*/

int	main(void)
{
	int	value;
	int	ret;

	value = 7;
	ret = ft_parse_int("-2147483648", &value);
	printf("Test 1: %d [%d]\n", ret, value);

	value = 7;
	ret = ft_parse_int("2147483648", &value);
	printf("Test 2: %d [%d]\n", ret, value);

	ret = ft_parse_int("+42", &value);
	printf("Test 3: %d [%d]\n", ret, value);
	return (0);
}

/*
EDGE CASES:
Assume 32-bit int for these examples; reject NULL output and malformed tokens.

LEARNING CHECK:
1. Why check before multiplying?
2. Why is INT_MIN special?
3. Why preserve out on failure?
4. How does this prevent invalid stacks?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

cat > 02_ft_strategy_flag.c <<'EOF'
#include <stdio.h>

int	ft_strategy_flag(const char *text)
{
	
}

/*
GOAL:
Map --simple, --medium, --complex, --adaptive to 0, 1, 2, 3; return -1 for other strings.

TODO:
1. Compare the complete token without external strcmp.
2. Reject prefixes and unknown flags.
3. Return the matching strategy ID.

EXPECTED OUTPUT:
Test 1: 0
Test 2: 2
Test 3: 3
Test 4: -1
Test 5: -1
*/

int	main(void)
{
	printf("Test 1: %d\n", ft_strategy_flag("--simple"));

	printf("Test 2: %d\n", ft_strategy_flag("--complex"));

	printf("Test 3: %d\n", ft_strategy_flag("--adaptive"));

	printf("Test 4: %d\n", ft_strategy_flag("--bench"));

	printf("Test 5: %d\n", ft_strategy_flag("--mediumx"));
	return (0);
}

/*
EDGE CASES:
NULL and exact matches.

LEARNING CHECK:
1. Why match the entire flag?
2. Why separate bench from strategy?
3. What is the default ID?
4. How should conflicting flags be handled?

NOTE:
The function is intentionally empty. Implement it yourself.
Implement before compiling or running: the return value is undefined otherwise.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
EOF

echo "Exercises reset successfully!"
