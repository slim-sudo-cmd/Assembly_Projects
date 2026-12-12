           ARM64 For-Loop Sum & Syscall (`for_loop_sum.s`)

-> An introductory ARM64 assembly program on Linux that prints a banner using `printf`, sums integers from `0` through `10` (`55`), and exits directly through the Linux kernel using `svc #0` (`__NR_exit`, syscall `93`).

## >>> What It Does

1. Sets up a 48-byte stack frame (stp / ldp) and preserves callee-saved registers (x19, x20, x29, x30).

2. Loads .lc_title_highlight from .rodata using adrp and `:lo12:` and prints it with `bl printf`.

3. Loops with 'x19` (`i`) from `0` to `10`, accumulating the sum into `x20` (`0 + 1 + 2 + ... + 10 = 55`).

4. Moves the result into `w0`, restores stack/register state, sets `x8 = #93`, and invokes `svc #0` so the exit status (`$?`) is `55`.

## >>> Build and Run

```bash
gcc -g for_loop_sum.s -o for_loop_sum -lm
./for_loop_sum
echo $?

