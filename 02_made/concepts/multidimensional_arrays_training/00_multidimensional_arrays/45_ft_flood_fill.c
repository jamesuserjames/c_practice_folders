#include <stdio.h>

static int	ft_connected(int seen[3][3], int row, int col)
{
	if (row > 0 && seen[row - 1][col])
		return (1);
	if (row < 2 && seen[row + 1][col])
		return (1);
	if (col > 0 && seen[row][col - 1])
		return (1);
	if (col < 2 && seen[row][col + 1])
		return (1);
	return (0);
}

static int	ft_scan(int grid[3][3], int seen[3][3], int old)
{
	int	i;
	int	row;
	int	col;
	int	changed;

	i = 0;
	changed = 0;
	while (i < 9)
	{
		row = i / 3;
		col = i % 3;
		if (!seen[row][col] && grid[row][col] == old
			&& ft_connected(seen, row, col))
		{
			seen[row][col] = 1;
			changed = 1;
		}
		i++;
	}
	return (changed);
}

static void	ft_init_seen(int seen[3][3])
{
	int	i;

	i = 0;
	while (i < 9)
	{
		seen[i / 3][i % 3] = 0;
		i++;
	}
}

static void	ft_recolor(int grid[3][3], int seen[3][3], int color)
{
	int	i;

	i = 0;
	while (i < 9)
	{
		if (seen[i / 3][i % 3])
			grid[i / 3][i % 3] = color;
		i++;
	}
}

void	ft_flood_fill(int grid[3][3], int row, int col, int color)
{
	int	seen[3][3];
	int	old;
	int	changed;

	if (row < 0 || row >= 3 || col < 0 || col >= 3)
		return ;
	old = grid[row][col];
	if (old == color)
		return ;
	ft_init_seen(seen);
	seen[row][col] = 1;
	changed = 1;
	while (changed)
		changed = ft_scan(grid, seen, old);
	ft_recolor(grid, seen, color);
}

/*
GOAL:
Recolor the entire orthogonally connected region matching the starting cell.

TODO:
1. Read the original color at the starting cell.
2. Visit connected cells with that original color.
3. Stop at borders, other colors, and already recolored cells.

EXPECTED OUTPUT:
Before:
{1, 1, 0},
{1, 0, 0},
{0, 0, 1},

After:
{9, 9, 0},
{9, 0, 0},
{0, 0, 1},
Test 1: 9 9 9
Test 2: 0 1
*/

static void	ft_test_print_grid(int grid[3][3]);

int	main(void)
{
	int	grid[3][3] = {
		{1, 1, 0},
		{1, 0, 0},
		{0, 0, 1}
	};

	printf("Before:\n");
	ft_test_print_grid(grid);
	ft_flood_fill(grid, 0, 0, 9);
	printf("\nAfter:\n");
	ft_test_print_grid(grid);
	printf("Test 1: %d %d %d\n", grid[0][0], grid[0][1], grid[1][0]);
	printf("Test 2: %d %d\n", grid[1][1], grid[2][2]);
	return (0);
}

static void	ft_test_print_grid(int grid[3][3])
{
	int	i;

	i = 0;
	while (i < 3)
	{
		printf("{%d, %d, %d},\n", grid[i][0],
			grid[i][1], grid[i][2]);
		i++;
	}
}

/*
EDGE CASES:
If new color equals original color, return immediately to avoid infinite recursion.

LEARNING CHECK:
1. Why must the original color be remembered?
2. What four neighbors can be reached?
3. Where must recursion stop?
4. What happens if new color equals old color?

NOTE:
Implement the exercise function yourself; testing helpers are provided.
Do not run the test before implementing a non-void function.
Keep implementation functions at or below 25 lines and respect 42 Norm.
*/
