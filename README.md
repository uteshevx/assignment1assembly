# Assignment 1 — Numeric Data Inspector

**Course:** Programming in Assembler  
**Architecture:** x86-64  
**Assembler:** NASM  
**IDE and debugger:** SASM

## A. Project Overview

This project introduces basic x86-64 assembly programming with NASM. Numeric Data Inspector declares integers of different sizes, copies data between memory and registers, performs arithmetic, and saves results for inspection in SASM.

The program indicates:

- Directives for byte, word, doubleword and quadword.
- `MOV` and `MOVZX` data transfer.
- Addition, subtraction, multiplication, and division.
- Two's-complement signed integer arithmetic.
- Examining memory values and registers in the debugger.

## B. Environment and Program Structure

| Component | Setting |
|---|---|
| IDE | SASM |
| Assembler | NASM |
| Architecture | x86-64 |
| Syntax | NASM, Intel-style operand order |
| Source file | `src/numeric_inspector.asm` |

The source file is organized into three sections:

- `.data` stores initialized values.
- `.bss` reserves memory for copied values and arithmetic results.
- `.text` contains the program instructions. `global main` makes the entry point visible, and `main:` marks where execution starts.

`MULTIPLIER equ 3` is an assembly-time constant. It does not occupy storage in `.data` or `.bss`.

## C. Data Representation

### Declared variables

| Variable | NASM directive | Initial value | Size |
|---|---|---:|---:|
| `byte_value` | `db` | `0x2A` | 1 byte (8 bits) |
| `word_value` | `dw` | `0x1234` | 2 bytes (16 bits) |
| `dword_value` | `dd` | `0x12345678` | 4 bytes (32 bits) |
| `qword_value` | `dq` | `0x1122334455667788` | 8 bytes (64 bits) |
| `first_number` | `dq` | 125 | 8 bytes |
| `second_number` | `dq` | 8 | 8 bytes |
| `signed_number` | `dq` | -37 | 8 bytes |

`db`, `dw`, `dd`, and `dq` define data items that are 1, 2, 4, and 8 bytes long. A variable occupies storage and can hold a value. `MULTIPLIER equ 3` names a fixed assembly-time constant and does not allocate variable storage.

### Number systems and examples

Binary is base 2 and uses the digits 0 and 1. Decimal is base 10. Hexadecimal is base 16, using digits 0–9 and A–F. Each hexadecimal digit represents four binary bits.

| Decimal | Binary | Hexadecimal |
|---:|---|---|
| 42 | `00101010` | `0x2A` |
| 125 | `01111101` | `0x7D` |
| 8 | `00001000` | `0x08` |
| 4660 | `0001001000110100` | `0x1234` |

A byte contains 8 bits, a word 16 bits, a doubleword 32 bits, and a quadword 64 bits.

### Signed integer representation

Unsigned integers represent zero and positive values. Signed integers can also represent negative values. For the same number of bits, unsigned integers have a larger positive range, while signed integers use two’s complement to represent negative values.

### Little-endian representation

x86-64 stores the least significant byte at the lowest memory address. For `qword_value = 0x1122334455667788`, the bytes from the lowest to the highest address are:

| Memory offset | Byte |
|---:|---|
| +0 | `0x88` |
| +1 | `0x77` |
| +2 | `0x66` |
| +3 | `0x55` |
| +4 | `0x44` |
| +5 | `0x33` |
| +6 | `0x22` |
| +7 | `0x11` |

## D. Implementation and Results

### Data transfer instructions

The `MOV` instruction transfers data between operands of compatible sizes. `MOVZX` moves a smaller unsigned value into a larger register and fills the upper bits with zero. The program uses `MOVZX` for bytes and words. It loads a doubleword into `EAX`; in x86-64 mode, writing to `EAX` also clears the upper half of `RAX`. It loads a quadword directly into `RAX`. Each loaded value is then saved in a separate `.bss` variable.

### Copied values inspected in SASM

The debugger's memory panel shows the original values alongside their copies. The decimal and hexadecimal forms below represent the same stored bit patterns.

| Original | Copy | Size | Hexadecimal | Decimal |
|---|---|---:|---:|---:|
| `byte_value` | `byte_copy` | 1 byte | `0x2A` | 42 |
| `word_value` | `word_copy` | 2 bytes | `0x1234` | 4660 |
| `dword_value` | `dword_copy` | 4 bytes | `0x12345678` | 305419896 |
| `qword_value` | `qword_copy` | 8 bytes | `0x1122334455667788` | 1234605616436508552 |
| `first_number` | `first_copy` | 8 bytes | `0x7D` | 125 |
| `second_number` | `second_copy` | 8 bytes | `0x08` | 8 |

For `qword_copy`, select the quadword (`q`) display type in SASM's memory panel to see all 64 bits. The default doubleword (`d`) display shows only 32 bits. The `qword_copy` screenshot also shows the GDB command `x/gx &qword_copy`, which displays the full value in hexadecimal.

### Arithmetic instructions

| Instruction | Purpose in the program |
|---|---|
| `ADD` | Adds the positive values and performs the signed addition |
| `SUB` | Subtracts the second positive value from the first |
| `IMUL` | Multiplies the two positive values |
| `XOR` | Clears `EDX` before division |
| `DIV` | Divides the unsigned dividend by the second value |

For 64-bit `DIV`, the dividend is held in `RDX:RAX`. The program clears `EDX`, loads 125 into `RAX`, and divides by 8. Afterward, `RAX` contains the quotient and `RDX` contains the remainder. The signed calculation adds 8 to -37 using the two's-complement representation already stored in memory.

### Arithmetic results checked in SASM

| Operation | Calculation | Expected | Observed |
|---|---|---:|---:|
| Addition | 125 + 8 | 133 | 133 |
| Subtraction | 125 - 8 | 117 | 117 |
| Multiplication | 125 × 8 | 1000 | 1000 |
| Division quotient | 125 ÷ 8 | 15 | 15 |
| Division remainder | 125 mod 8 | 5 | 5 |
| Signed addition | -37 + 8 | -29 | -29 |

The results are stored in `sum_result`, `difference_result`, `product_result`, `quotient_result`, `remainder_result`, and `signed_result` in `.bss`.

### Debugger screenshot

The memory panel shows the six arithmetic results. The register panel shows the final signed result (`RAX = -29`) and division remainder (`RDX = 5`).

#### 1. Overall
![SASM debugger with arithmetic results](docs/screenshots/overall.png)

#### 2. Successful Program Execution
 
 ![launch](docs/screenshots/launch.png) 
 
#### 3. Register

 ![register](docs/screenshots/register.png) 

#### 4. Memory values
 
 ![results](docs/screenshots/results.png) 
 
 ![results 2](docs/screenshots/results2.png) 

#### 5. Little-endian
 
 ![little endian](docs/screenshots/Little-endian.png)  

#### 6. Signed result
 
 ![signed result](docs/screenshots/signed_result.png) 

#### 7. Qword-copy value
 
 ![qword copy](docs/screenshots/qword_copy.png)

## E. Instructions to Assemble and Run

1. Open SASM.
2. In Settings, choose NASM and x86-64 mode.
3. Open `src/numeric_inspector.asm`.
4. Build and run the program.
5. Use the debugger's memory panel to inspect the result variables. Check registers while stepping through the instructions.

The program does not require keyboard input or formatted console output. Its results are inspected in SASM's debugger.

## F. Reflection

I learnt how data is transferred between memory and registers using NASM commands and how calculations are carried out by the processor. Identifying where variables were stored within memory was one of the most difficult aspects for me. Also recognising which register contained both the quotient and remainder following a division calculation proved tricky. To help identify answers I stepped through my code and labelled variables within the memory section of the SASM debugger.

Compared to higher level languages, assembly requires me to specify which register to use for each operation. I can observe exactly what the processor does for example reading in, then adding together, data before saving it. This exercise assisted me to further recognise how instructions, registers and memory interact.

## G. Data Representation Analysis

### 1. Binary, decimal, and hexadecimal

Binary uses base 2 and the digits 0 and 1. Decimal uses base 10. Hexadecimal uses base 16, with digits 0–9 and A–F. Hexadecimal is a compact way to write binary values because each hexadecimal digit represents four bits.

### 2. Convert decimal 42

`42 = 32 + 8 + 2`, so `42 = 00101010₂ = 0x2A`.

### 3. Number of bits in each data size

A byte is 8 bits, a word is 16 bits, a doubleword is 32 bits, and a quadword is 64 bits.

### 4. Signed and unsigned integers

Unsigned integers represent zero and positive numbers. Signed integers can also represent negative numbers. Two's complement is the signed representation used in this program.

### 5. Two's-complement representation of negative values

To form a negative value, invert the bits of the positive value and add one. For example, -29 in 64 bits is `0xFFFFFFFFFFFFFFE3`.

### 6. Little-endian byte ordering

x86-64 uses little-endian byte ordering for historical compatibility with earlier x86 processors. In this format, the least significant byte is stored at the lowest memory address. For qword_value = 0x1122334455667788, the bytes appear in memory as 88 77 66 55 44 33 22 11, from the lowest to the highest address. This also lets a program access the low-order byte, word, or doubleword of a value starting at the same address.

### 7. Registers and memory locations

A small area within the CPU called a register holds values that instructions currently need. RAM has many memory locations, each with its own address, where programs store their data. The CPU accesses registers directly through instructions, whereas memory operands indicate data at specific addresses.

### 8. Loading a value with `MOVZX`

`MOVZX` copies a smaller unsigned value into a larger register and fills the added upper bits with zero. Loading byte value `0x2A` into `RAX` produces `0x000000000000002A`.

### 9. Difference between `MOV` and `MOVZX`

`MOV` copies data using the operand sizes given. `MOVZX` copies a smaller unsigned value into a larger destination and zero-fills the upper bits.

### 10. Instruction pointer and general-purpose registers

The instruction pointer (`RIP`) identifies the address of the next instruction. General-purpose registers hold values and intermediate results that instructions read, calculate with, and store.

## Conclusion

The Numeric Data Inspector demonstrates NASM data declarations, transfers between memory and registers, arithmetic instructions, signed integer representation, and little-endian byte order. The arithmetic results were checked in SASM's debugger and matched the expected values.

