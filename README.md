# ECE 3300 - Lab 3
## Combinational-Circuit Building Blocks

### Equipment and Software
- Nexys A7-100T FPGA Board
- Vivado 2022.2
- Verilog HDL

## Lab Objective

The purpose of this lab is to design and implement
combinational circuits using priority encoders,
decoders, multiplexers, and seven-segment display
converters.

---

## Part 1: Priority Encoder

### Description

A 16-to-4 priority encoder was connected to the
16 switches on the FPGA board. The hexadecimal
value of the highest active switch is displayed
on the rightmost seven-segment digit.

### Block Diagram
![Part_1_Block_Diagram](https://github.com/jmasangkay/ECE3300-Lab3/blob/main/Lab%203%20Combinational%20Circuit%20Building%20Blocks.pdf)

### Simulation Results
### Simulation Results

#### Part 1 - Priority Encoder

![Part 1 Simulation 1]([Sim_Results_Lab3/Screenshot%202026-12-02%20134215.png](https://github.com/jmasangkay/ECE3300-Lab3/blob/main/Sim_Results_Lab%203/Screenshot%202026-12-02%20134215.png))

![Part 1 Simulation 2](Sim_Results_Lab3/Screenshot%202026-12-02%20134238.png)(https://github.com/jmasangkay/ECE3300-Lab3/blob/main/Sim_Results_Lab%203/Screenshot%202026-12-02%20134238.png)

#### Part 2 - Seven-Segment Display Driver

![Part 2 Simulation 1](Sim_Results_Lab3/Screenshot%202026-12-02%20134326.png)(https://github.com/jmasangkay/ECE3300-Lab3/blob/main/Sim_Results_Lab%203/Screenshot%202026-12-02%20134326.png)

![Part 2 Simulation 2](Sim_Results_Lab3/Screenshot%202026-12-02%20134350.png)(https://github.com/jmasangkay/ECE3300-Lab3/blob/main/Sim_Results_Lab%203/Screenshot%202026-12-02%20134350.png)

#### Part 3 - Simple Calculator

![Part 3 Simulation 1](Sim_Results_Lab3/Screenshot%202026-12-02%20162500.png)(https://github.com/jmasangkay/ECE3300-Lab3/blob/main/Sim_Results_Lab%203/Screenshot%202026-12-02%20162500.png)

![Part 3 Simulation 2](Sim_Results_Lab3/Screenshot%202026-12-02%20162535.png)(https://github.com/jmasangkay/ECE3300-Lab3/blob/main/Sim_Results_Lab%203/Screenshot%202026-12-02%20162535.png)

### FPGA Demonstration

The priority encoder was successfully tested on
the FPGA board. When multiple switches were
activated, the highest-numbered switch was
displayed.

### Video Demonstration
(https://drive.google.com/file/d/1ksmnOhoox7pF2uJ2kVYG8nf8mCpwc-X9/view?usp=drivesdk)

(https://drive.google.com/file/d/1XNa99Ei7H2sKCgkCXqb69yRg7A1VQn5v/view?usp=drivesdk)

(https://drive.google.com/file/d/194KtE17d7vRT0xdFirx3NE-e1vFjagOh/view?usp=drivesdk) 

---

## Part 2: Seven-Segment Display Driver

### Description

A seven-segment display driver was implemented
using a generic decoder and a hexadecimal-to-
seven-segment converter. Switches SW0 through
SW2 control both the displayed number and
the location of the active digit.

### Simulation Results

- Total tests: 8
- Tests passed: 8
- Total errors: 0

### FPGA Demonstration

All eight switch combinations were successfully
tested on the FPGA board. The numbers 0 through
7 appeared on their corresponding display digits.

### Lab Question

**What would happen if input X changed very
quickly, approximately 30 times per second
or more?**

If the input cycles through the digit values
quickly enough, multiple seven-segment digits
may appear to be illuminated simultaneously
due to persistence of vision. This is the
principle behind multiplexed seven-segment
displays.

### Video Demonstration

---

## Part 3: Simple Calculator

### Description

The simple calculator from Lab 2 was combined
with a binary-to-BCD converter, a 4-to-1
multiplexer, and the seven-segment display
driver from Part 2.

The calculator performs addition, subtraction,
and multiplication. The result is converted
into three BCD digits, which can be displayed
individually using the digit selection switches.

### Switch Assignments

| Switches | Function |
|---|---|
| SW3-SW0 | Input X |
| SW7-SW4 | Input Y |
| SW9-SW8 | Digit selection |
| SW15-SW14 | Operation selection |

### Operation Selection

| SW15 | SW14 | Operation |
|---|---|---|
| 0 | 0 | Addition |
| 0 | 1 | Subtraction |
| 1 | 0 | Multiplication |
| 1 | 1 | Multiplication |

### Output Assignments

| Output | Function |
|---|---|
| AN4 | Ones digit |
| AN5 | Tens digit |
| AN6 | Hundreds digit |
| AN7 | Unused digit, displays zero |
| LED14 | Carry-out |
| LED15 | Overflow |

### Simulation Results

- Total tests: 32
- Tests passed: 32
- Total errors: 0

### FPGA Demonstration

The calculator was implemented on the FPGA
board to demonstrate arithmetic operations,
digit selection, carry-out, and overflow.

### Video Demonstration

---

## Conclusion

This lab demonstrated how combinational circuit
building blocks can be combined to create more
complex digital systems. Priority encoders,
decoders, multiplexers, and seven-segment
display converters were implemented using
Verilog and verified through simulation and
FPGA board testing.
