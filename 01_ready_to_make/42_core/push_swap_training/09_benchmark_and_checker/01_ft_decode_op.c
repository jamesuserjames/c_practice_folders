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
