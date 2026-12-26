# asm-echo

A small echo command in x86-64 assembly for Linux.

**Created:** 17 August 2026  
**Last changed:** 17 August 2026

## About

Prints its first argument followed by a newline. It reads `argc` and `argv` straight from the stack, finds the string's length by hand, and uses the `write` system call.

## Tools and libraries

- [NASM](https://www.nasm.us) (assembler)
- `ld`, from GNU binutils (linker)
- No libraries: it talks to the Linux kernel directly through system calls

## Building

```
nasm -felf64 echo.asm && ld echo.o -o echo
```

## Usage

```
$ ./echo hello
hello
```

Exits with code 2 unless it gets exactly one argument.

## To do

- Print more than one argument.
- Show a usage message when the argument count is wrong.

## Known bugs

- None known.

## License

MIT, see [LICENSE](LICENSE).
