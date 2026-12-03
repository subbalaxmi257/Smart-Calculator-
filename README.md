# 8085 SmartCalc — Mini Project

## What is included
- `index.html`: colourful interactive calculator website (no installation required).
- `smartcalc.asm`: 8085 assembly program for GNUSim8085.
- The website is an educational interface; it does not execute the assembly code. Verify the same inputs in GNUSim8085.

## Part A — Run the website
1. Extract the ZIP file.
2. Double-click `index.html` to open it in Microsoft Edge or Chrome.
3. Enter Operand A and Operand B (whole numbers from 0 to 255).
4. Choose Addition, Subtraction, Multiplication, or Division.
5. Click **Execute**. The page shows decimal/hex output, an illustrative instruction trace, registers, status, and recent calculations.

## Part B — Run the assembly program in GNUSim8085
1. Open GNUSim8085.
2. Open `smartcalc.asm` in a text editor. Copy the assembly program into the GNUSim8085 editor if your version does not open `.asm` files directly.
3. Assemble/compile the program, then set the execution start address to `2000H` if your simulator asks for it.
4. Enter the input bytes in memory:
   - `3000H`: operation code
   - `3001H`: Operand A
   - `3002H`: Operand B
5. Run the program, then inspect:
   - `3003H`: result low byte (or quotient for division)
   - `3004H`: result high byte (or remainder for division)
   - `3005H`: status (00H success, 01H divide by zero, 02H invalid operation)

Some GNUSim8085 versions have different editor and memory-window layouts. If your screen looks different, send a screenshot and I can guide you on the exact controls.

## Operation codes
| Operation | Code at 3000H |
|---|---|
| Addition | `01H` |
| Subtraction | `02H` |
| Multiplication | `03H` |
| Division | `04H` |

## Test cases
| Operation | A | B | Expected output |
|---|---:|---:|---|
| Addition | 25 (`19H`) | 7 (`07H`) | 32 = `20H`; high byte `00H` |
| Addition with carry | 200 (`C8H`) | 100 (`64H`) | 300 = low `2CH`, high `01H` |
| Subtraction | 25 (`19H`) | 7 (`07H`) | 18 = `12H`; high byte `00H` |
| Subtraction with borrow | 7 (`07H`) | 25 (`19H`) | low `EEH` (modulo-256 result), high marker `FFH` |
| Multiplication | 20 (`14H`) | 13 (`0DH`) | 260 = low `04H`, high `01H` |
| Division | 25 (`19H`) | 7 (`07H`) | quotient `03H` (3), remainder `04H` (4) |
| Division by zero | 25 (`19H`) | 0 (`00H`) | `3003H=FFH`, `3004H=FFH`, status `01H` |

## How the program works
- `LDA address` loads a byte from memory into accumulator A.
- `STA address` stores accumulator A into memory.
- `MOV` copies a value between registers.
- `ADD` and `SUB` perform arithmetic.
- `CPI` compares the accumulator with an immediate value.
- `JZ` jumps when the zero flag is set.
- `JC` jumps when the carry flag is set.
- `MUL` uses repeated addition because 8085 has no single multiplication instruction.
- `DIV` uses repeated subtraction because 8085 has no single division instruction.
- `HLT` stops execution.

## Project objectives
1. Understand 8085 registers, memory addressing, and accumulator operations.
2. Implement basic arithmetic using assembly instructions.
3. Observe carry/borrow and 16-bit results.
4. Compare a user-friendly website interface with a real assembly-language simulation.

## Important implementation note
The website is a front-end teaching aid and displays an illustrative trace. It is not a cycle-accurate 8085 emulator. Run `smartcalc.asm` in GNUSim8085 to demonstrate the actual assembly execution.
