# 8-bit Accumulator CPU: Architecture

## Specs
- Data width: 8 bits
- Instruction width: 8 bits, [7:4] opcode, [3:0] address
- Memory: 16 bytes
- Registers: Accumulator (ACC), Program Counter (PC), Instruction Register (IR)
- Flags: Zero (Z), Carry (C)

## Instruction set
| Opcode | Mnemonic | Operation |
|--------|----------|-----------|
| 0000 | LDA addr | ACC <- mem[addr] |
| 0001 | STA addr | mem[addr] <- ACC |
| 0010 | ADD addr | ACC <- ACC + mem[addr] |
| 0011 | SUB addr | ACC <- ACC - mem[addr] |
| 0100 | AND addr | ACC <- ACC & mem[addr] |
| 0101 | OR addr  | ACC <- ACC \| mem[addr] |
| 0110 | JMP addr | PC <- addr |
| 0111 | JZ addr  | if Z=1, PC <- addr |
| 1111 | HLT      | stop |

## Instruction cycle
1. Fetch: IR <- mem[PC], then PC <- PC + 1
2. Decode: read the opcode in IR[7:4]
3. Execute: perform the operation