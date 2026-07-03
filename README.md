\# RISC-V Processor with Hazard Detection



This repository contains a 32-bit RISC-style pipelined processor designed in Verilog using Xilinx Vivado. The processor includes a complete datapath, control unit, ALU, register file, instruction memory, data memory, forwarding unit, and hazard detection unit.



The main focus of this project is to implement and understand pipelined processor execution along with data hazard handling using forwarding and stalling.



\---



\## Project Overview



This project implements a pipelined processor with multiple instruction execution stages. The processor is designed using modular Verilog files so that each hardware block can be understood and tested separately.



The design includes:



\- Program Counter logic

\- Instruction Memory

\- Register File

\- Sign Extender

\- ALU

\- Data Memory

\- Control Unit

\- Forwarding Unit

\- Hazard Detection Unit

\- Pipeline registers

\- Branch and jump PC selection logic

\- Stall and NOP insertion mechanism



The top-level module of the project is:



```verilog

Top.v

```



\---



\## Key Features



\### Pipelined Datapath



The processor is designed using a pipelined datapath. Pipeline registers are used to separate different instruction execution stages.



The main instruction flow is:



```text

Instruction Fetch -> Instruction Decode -> Execute -> Memory -> Write Back

```



Pipeline registers are used between stages to hold instruction, PC, operand, control, and result values.



\---



\### Hazard Detection



The project contains a dedicated hazard detection unit:



```text

Hazard\_unit.v

```



The hazard unit detects situations where an instruction depends on the result of a previous instruction that is not yet available.



When a load-use hazard is detected, the processor generates a stall signal. This prevents incorrect execution by:



\- Freezing the Program Counter

\- Freezing the IF/ID pipeline register

\- Inserting a NOP into the pipeline

\- Allowing the required data to become available before continuing execution



The NOP instruction used in the design is:



```verilog

32'h83FFF800

```



\---



\### Forwarding Unit



The processor also includes a forwarding unit:



```text

Forward\_unit.v

```



The forwarding unit reduces unnecessary stalls by forwarding results from later pipeline stages to earlier stages when required.



Forwarding helps resolve data hazards by selecting data from:



\- Execute stage result

\- Memory stage result

\- Write-back stage result

\- Register file output



The forwarding select signals are:



```verilog

fwdA

fwdB

```



These signals select the correct source for the ALU input operands.



\---



\### Branch and Jump Handling



The processor supports branch and jump handling using PC selection logic.



The next PC can be selected from:



\- `PC + 4`

\- Branch target address

\- Jump target address

\- Default/zero input



Branch target generation uses:



\- Sign extension

\- Left shift by 2

\- PC-relative address addition



The design also includes an annul/NOP insertion mechanism to handle incorrect instructions fetched after branch or jump changes.



\---



\### ALU



The ALU is implemented in:



```text

ALU.v

```



The ALU supports arithmetic, logical, comparison, and shift operations.



| ALU Function | Operation |

|---|---|

| `0000` | Addition |

| `0001` | Subtraction |

| `0100` | Equal comparison |

| `0101` | Signed less-than comparison |

| `0110` | Signed less-than-or-equal comparison |

| `1000` | Bitwise AND |

| `1001` | Bitwise OR |

| `1010` | Bitwise XOR |

| `1011` | Bitwise XNOR |

| `1100` | Logical left shift |

| `1101` | Logical right shift |

| `1111` | Arithmetic right shift |



\---



\### Register File



The register file is implemented in:



```text

Register\_file.v

```



Features:



\- 32 general-purpose registers

\- Two read ports

\- One write port

\- Synchronous write operation

\- Register `R31` works as a zero register



Register `R31` always reads as zero, which is useful for RISC-style instruction execution.



\---



\### Instruction Memory



Instruction memory is implemented in:



```text

Instruction\_Memory.v

```



The instruction memory stores 32-bit instructions. Instructions are word-aligned and addressed using the program counter.



To test a different program, the instruction values inside `Instruction\_Memory.v` can be modified.



\---



\### Data Memory



Data memory is implemented in:



```text

Data\_memory.v

```



Features:



\- Word-addressable memory

\- Synchronous write

\- Controlled read using memory output enable

\- Used for load and store instructions



\---



\## Main Source Files



| File | Description |

|---|---|

| `Top.v` | Top-level module connecting datapath and control unit |

| `Datapath\_unit.v` | Main pipelined datapath of the processor |

| `Control\_unit.v` | Generates processor control signals based on opcode and zero flag |

| `Hazard\_unit.v` | Detects hazards and generates stall signal |

| `Forward\_unit.v` | Generates forwarding select signals |

| `ALU.v` | Arithmetic and logic unit |

| `Register\_file.v` | 32-register file |

| `Instruction\_Memory.v` | Stores program instructions |

| `Data\_memory.v` | Data memory for load/store instructions |

| `Sign\_Extender.v` | Sign-extends immediate values |

| `Adder.v` | 32-bit adder |

| `PC\_4.v` | Computes `PC + 4` |

| `PCSEL\_mux.v` | Selects the next PC value |

| `LS\_2.v` | Left shift by 2 for branch offset |

| `Mux\_2to1.v` | 32-bit 2-to-1 multiplexer |

| `Mux\_2to1\_5bits.v` | 5-bit 2-to-1 multiplexer |

| `Nor\_gate.v` | Zero flag generation logic |

| `Register.v` | 32-bit register |

| `Register\_en.v` | 32-bit register with enable |

| `Register\_1.v` | 1-bit register |

| `Register\_2.v` | 2-bit register |

| `Register\_4.v` | 4-bit register |



\---



\## Top-Level Module



The top-level module is:



```verilog

module Top(

&#x20;   input clk,

&#x20;   input reset,

&#x20;   output z,

&#x20;   output \[5:0] opcode,

&#x20;   output \[3:0] alufn\_debug,

&#x20;   output \[1:0] wdsel\_debug,

&#x20;   output \[1:0] pcsel\_debug,

&#x20;   output werf\_debug,

&#x20;   output bsel\_debug,

&#x20;   output asel\_debug,

&#x20;   output mwr\_debug,

&#x20;   output moe\_debug,

&#x20;   output ra2sel\_debug

);

```



\### Inputs



| Signal | Description |

|---|---|

| `clk` | Clock input |

| `reset` | Reset input |



\### Outputs



| Signal | Description |

|---|---|

| `z` | Zero flag |

| `opcode` | Current instruction opcode |

| `alufn\_debug` | ALU function debug signal |

| `wdsel\_debug` | Write-back select debug signal |

| `pcsel\_debug` | PC select debug signal |

| `werf\_debug` | Register file write enable debug signal |

| `bsel\_debug` | ALU B input select debug signal |

| `asel\_debug` | ALU A input select debug signal |

| `mwr\_debug` | Memory write enable debug signal |

| `moe\_debug` | Memory output enable debug signal |

| `ra2sel\_debug` | Register address select debug signal |



\---



\## Control Signals



The control unit generates the following signals:



| Signal | Purpose |

|---|---|

| `pcsel` | Selects next PC source |

| `ra2sel` | Selects second register address source |

| `asel` | Selects ALU A input |

| `bsel` | Selects ALU B input |

| `moe` | Memory output enable |

| `mwr` | Memory write enable |

| `wdsel` | Selects write-back data |

| `werf` | Register file write enable |

| `alufn` | Selects ALU operation |



\---



\## Supported Instruction Types



The processor decodes instructions using the opcode field:



```verilog

instruction\[31:26]

```



The current design supports the following instruction classes:



| Instruction Type | Description |

|---|---|

| Register-register ALU | ALU operation using two register operands |

| Register-immediate ALU | ALU operation using one register and one immediate operand |

| Load | Load data from memory |

| Store | Store data to memory |

| Load relative | Load data using PC-relative addressing |

| Jump | Change program flow using jump target |

| Branch if equal | Branch when zero/equality condition is true |

| Branch if not equal | Branch when zero/equality condition is false |



\---



\## Hazard Handling Logic



\### Forwarding



Forwarding is used when the required result has already been computed but has not yet been written back to the register file.



Forwarding priority:



```text

Execute stage -> Memory stage -> Write-back stage -> Register File

```



Forwarding select encoding:



| Select Value | Source |

|---|---|

| `00` | Register file output |

| `01` | Execute-stage forwarded data |

| `10` | Memory-stage forwarded data |

| `11` | Write-back-stage forwarded data |



\---



\### Stalling



Stalling is used when forwarding alone cannot solve the hazard, especially for load-use hazards.



When a stall occurs:



\- PC update is disabled

\- IF/ID pipeline register is held

\- A NOP is inserted into the pipeline

\- The dependent instruction waits until the data is available



This prevents incorrect execution due to unavailable operand values.



\---



\## How to Open the Project in Vivado



1\. Open Xilinx Vivado.

2\. Click on \*\*Open Project\*\*.

3\. Select the project file:



```text

Beta\_Processor.xpr

```



4\. Open the source files from:



```text

Beta\_Processor.srcs

```



5\. Set `Top.v` as the top module.

6\. Run simulation, synthesis, or implementation as required.



\---



\## How to Modify the Program



The program instructions are stored inside:



```text

Instruction\_Memory.v

```



To test another program, modify the instruction values in the instruction memory.



Example:



```verilog

5'd0: Out = 32'hXXXXXXXX;

5'd1: Out = 32'hXXXXXXXX;

5'd2: Out = 32'hXXXXXXXX;

```



Each instruction is 32 bits wide and word-aligned.



\---



\## Repository Structure



```text

RISCV\_PROCESSOR\_WITH\_HAZARD\_DETECTION/

│

├── Beta\_Processor.xpr

├── Beta\_Processor.srcs/

│   └── sources\_1/

│       └── imports/

│           └── source\_files/

│

├── README.md

└── .gitignore

```



Important Verilog files:



```text

Top.v

Datapath\_unit.v

Control\_unit.v

Hazard\_unit.v

Forward\_unit.v

ALU.v

Register\_file.v

Instruction\_Memory.v

Data\_memory.v

Sign\_Extender.v

Adder.v

PC\_4.v

PCSEL\_mux.v

LS\_2.v

Mux\_2to1.v

Mux\_2to1\_5bits.v

Nor\_gate.v

Register.v

Register\_en.v

Register\_1.v

Register\_2.v

Register\_4.v

```



\---



\## Files Not Included in GitHub



Generated Vivado files and folders should not be committed because they are large and can be regenerated.



Ignored folders include:



```text

Beta\_Processor.runs/

Beta\_Processor.sim/

Beta\_Processor.cache/

Beta\_Processor.hw/

Beta\_Processor.ip\_user\_files/

.Xil/

```



Ignored generated files include:



```text

\*.log

\*.jou

\*.bit

\*.wdb

\*.rpt

\*.dcp

```



\---



\## Tools Used



\- Xilinx Vivado

\- Verilog HDL

\- Git

\- GitHub



\---



\## Learning Outcomes



This project helped in understanding:



\- Pipelined processor architecture

\- Instruction fetch, decode, execute, memory, and write-back stages

\- Control unit design

\- ALU design

\- Register file design

\- Instruction and data memory design

\- Data hazards

\- Load-use hazards

\- Forwarding logic

\- Pipeline stalling

\- Branch and jump handling

\- Verilog-based digital design using Vivado



\---



\## Current Status



The current version includes:



\- Complete processor datapath

\- Control unit

\- ALU

\- Register file

\- Instruction memory

\- Data memory

\- Hazard detection unit

\- Forwarding unit

\- Pipeline registers

\- Debug outputs from the top module



\---



\## Future Improvements



Possible future improvements include:



\- Adding a complete simulation testbench

\- Loading instruction memory from external `.mem` files

\- Adding more instruction support

\- Adding waveform screenshots

\- FPGA implementation using constraints

\- Performance analysis of stalls and forwarding

\- Documentation of instruction encoding



\---



\## Author



\*\*Ankur Mishra\*\*



Project: RISC-V Processor with Hazard Detection  

Designed using Verilog HDL and Xilinx Vivado.

