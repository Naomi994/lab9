## Hardware/ IO MAP 
8255 Register used 
- 0x640 Port A Digit Select
- Ox641 Port B Pattern for the Segment
- 0x643 Port C (Unused)
- 0x643 Control
Letter-->Binary-->Hexadecimal 
S --> 0b01101101--> 0x6D
H --> 0b01110110--> 0x76
E --> 0b11111001--> 0x79

## Process 
The control word is written to Port C, 0x643. 
Each letter is shown one at a time, and it goes out the screen from right to left. 
The registers: %bx hold the position, while %bp holds the direction (+1,-1) 
Each registers are used for their own purpose which are listed below: 
1. %al, Segment Pattern
2. %bx, holds the position of the current letter
3. %bp, handles the direction the letter appears
4. %cl, digit displayed
5. %di, counter
6. %si, delay counter
7. %dx, I/O port address 
