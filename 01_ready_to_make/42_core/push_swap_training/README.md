# 💻 Push_swap Training

Progressive standalone C exercises for the supplied Push_swap v1.0 group subject (two learners). Top of stack is index zero in array exercises. Linked stacks are introduced separately for your final implementation.

## 📁 Structure

- `00_parsing/` — 3 exercises
- `01_arrays_and_ranks/` — 5 exercises
- `02_stack_operations/` — 4 exercises
- `03_linked_stacks/` — 3 exercises
- `04_disorder_and_planning/` — 5 exercises
- `05_simple_sort/` — 1 exercises
- `06_medium_sort/` — 2 exercises
- `07_complex_sort/` — 2 exercises
- `08_adaptive_sort/` — 1 exercises
- `09_benchmark_and_checker/` — 3 exercises
- `10_integration/` — 2 exercises
- `11_final_project/` — separate mandatory and bonus starting headers, protected from resets.

## 🎯 Learning Goals

Practice strict integer parsing, rank compression, stack operations, pointer ownership, inversion counting, selection sort, chunk partitioning, radix sorting, adaptive selection, benchmarking and checker logic. Array harnesses are intentionally bounded to 32 elements; the final project must support arbitrary valid sizes using dynamic storage. The practice API is a design choice, not an official required prototype.

## ⚙️ Reset Exercises

```bash
bash 00_parsing/create_exercises.sh
bash reset_folders.sh
```

**Warning: resetting overwrites your exercise solutions.** Final project files are never reset.

## 🧪 Testing

Implement the empty function first, then compile an individual exercise:

```bash
cc -Wall -Wextra -Werror 00_parsing/00_ft_is_integer.c -o /tmp/ps_test
/tmp/ps_test
```

Compare the printed output with its GOAL block. Test code uses `printf` for convenience; it is not allowed in submitted code. Empty non-void functions are not safe to run. Add your own edge cases and randomized tests. The standalone harnesses are not submission files.

## 📚 Final Project

Use the headers in `11_final_project/` as a starting point, not a finished submission. Create `main.c`, parsing, stack, operations, algorithm and benchmark modules in mandatory; create `checker_bonus.c` and bonus input modules in bonus. Add a Makefile at the final project root that produces `push_swap` and `checker` (bonus), with `all`, `clean`, `fclean`, `re`, `bonus` and no unnecessary relinking. Use `cc -Wall -Wextra -Werror`. Libft is permitted; copy its sources and Makefile if used.

The subject allows read, write, malloc, free, exit and your own ft_printf or equivalent. No globals. Implement all 11 operations, strict errors to stderr, no output for absent arguments, and forced `--simple`, `--medium`, `--complex`, `--adaptive` (default). `--bench` prints initial disorder to two decimal percent places, actual strategy/class, total and all 11 counts to stderr only. Checker reads newline-terminated operations, emits OK/KO on stdout or Error on stderr.

The required move bounds are O(n²), O(n√n), O(n log n), and adaptive O(n) below 0.2 disorder, O(n√n) from 0.2 to below 0.5, O(n log n) from 0.5. A universal linear bound for the fixed low-disorder threshold is impossible in the finite-operation model (even a small arbitrary permuted block admits factorially many states). Confirm staff expectations; do not mislabel a fallback as linear. For medium sorting, prove both partition and extraction costs. Benchmark random 100/500 inputs against minimum 2000/12000, good 1500/8000, excellent 700/5500 (strictly below each threshold).

Before submission, move your finished code into the assigned repository and write its official README: italic first line naming both logins, Description, Instructions, Resources including AI use, algorithm choices and complexity justifications, contributions and threshold rationale. Both learners must understand the entire project. This training README is not the final submission README.
