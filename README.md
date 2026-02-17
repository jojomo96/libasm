# Libasm

## Project Overview
**Libasm** is a project focused on learning low-level programming by rewriting common C library functions in **x86-64 assembly** using **NASM (Intel syntax)**.

The goal is to build a static library called **`libasm.a`** containing assembly implementations of standard libc-like functions.

---

## Objectives
- Learn the basics of **x86-64 assembly**
- Understand the **System V AMD64 calling convention**
- Work with memory directly (pointers, bytes, strings)
- Handle **Linux syscalls** properly (`read`, `write`)
- Learn how to build a static library (`ar`)
- Learn how `errno` is set during syscall failures

---

## Requirements
- All code must be written in **64-bit assembly**
- Must use **NASM**
- Must use **Intel syntax**
- Must use `.s` assembly files (no inline ASM)
- Must not use the compilation flag: `-no-pie`
- Functions must not crash unexpectedly (segfault, bus error, etc.)
- Must compile into a static library named:

```bash
libasm.a
```

---

##  Project Structure

```
.
├── include/
│   └── libasm.h
├── src/
│   ├── mandatory/
│   │   ├── ft_strlen.s
│   │   ├── ft_strcpy.s
│   │   ├── ft_strcmp.s
│   │   ├── ft_write.s
│   │   ├── ft_read.s
│   │   └── ft_strdup.s
│   └── bonus/
│       ├── ft_atoi_base_bonus.s
│       ├── ft_list_push_front_bonus.s
│       ├── ft_list_size_bonus.s
│       ├── ft_list_sort_bonus.s
│       └── ft_list_remove_if_bonus.s
├── test/
│   └── main.c
├── obj/
├── Makefile
└── README.md
```

---

## Mandatory Functions
The following functions must be rewritten in assembly:

| Function | Description | Reference |
|---------|-------------|----------|
| `ft_strlen` | returns length of string | `man 3 strlen` |
| `ft_strcpy` | copies string into dest | `man 3 strcpy` |
| `ft_strcmp` | compares two strings | `man 3 strcmp` |
| `ft_write` | writes to fd (syscall) | `man 2 write` |
| `ft_read` | reads from fd (syscall) | `man 2 read` |
| `ft_strdup` | duplicates a string (malloc allowed) | `man 3 strdup` |

---

## Syscalls + errno Handling
`ft_read` and `ft_write` must behave like the real libc functions.

### Success
- return the number of bytes read/written

### Error
- return `-1`
- set `errno` correctly

To set `errno`, you are allowed to call:

- `errno_location` (Linux)
- `___error` (macOS)

---

## Bonus Part
The bonus part is only evaluated if the mandatory part is **perfect**.

### Linked List Structure

```c
typedef struct s_list
{
    void *data;
    struct s_list *next;
} t_list;
```

### Bonus Functions
- `ft_atoi_base`
- `ft_list_push_front`
- `ft_list_size`
- `ft_list_sort`
- `ft_list_remove_if`

---

## Compilation

### Build library
```bash
make
```

### Build with bonus
```bash
make bonus
```

### Clean object files
```bash
make clean
```

### Full clean
```bash
make fclean
```

### Rebuild everything
```bash
make re
```

---

## 🧪 Testing
A test program is recommended to validate behavior.

Example test run:

```bash
make test
./test/main
```

You should compare your functions with the original libc functions:
- `strlen`
- `strcpy`
- `strcmp`
- `read`
- `write`
- `strdup`

---

## Useful Resources
- NASM Documentation: https://www.nasm.us/docs.php
- Syscall Table (Linux x86_64): https://syscalls64.paolostivanin.com/
- System V AMD64 ABI: https://refspecs.linuxfoundation.org/elf/x86_64-abi-0.99.pdf
- Manual pages:
  ```bash
  man 3 strlen
  man 3 strcpy
  man 3 strcmp
  man 2 read
  man 2 write
  man 3 strdup
  ```

---

## Notes
- Your assembly must respect the calling convention.
- Return values must be in `rax`.
- Function arguments are passed in registers (`rdi`, `rsi`, `rdx`, ...).
- Your program must not crash during evaluation.

---

## Author

**jmoritz** 
