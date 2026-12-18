# FPGA ALU and Control Unit

An 8-bit arithmetic and logic datapath implemented in VHDL and Quartus Block Diagram Files for the Altera DE2. Two input registers capture operands, a Moore finite-state machine selects the operation through a one-hot decoder, and the board's seven-segment displays show the result in hexadecimal.

<p align="center">
  <img src="media/de2-board.jpeg" width="420" alt="Altera DE2 board with the seven-segment outputs illuminated">
</p>

[Watch the silent DE2 hardware demo](media/de2-demo.mp4) · [View the Quartus schematic photo](media/quartus-block-diagram.jpeg)

## Architecture

```mermaid
flowchart LR
    A["Operand A · 8 bits"] --> RA["Input register A"]
    B["Operand B · 8 bits"] --> RB["Input register B"]
    RA --> ALU["Clocked 8-bit ALU"]
    RB --> ALU
    STEP["Step input"] --> FSM["Nine-state Moore FSM"]
    FSM -->|"4-bit state"| DEC["Enabled 4-to-16 decoder"]
    DEC -->|"One-hot operation"| ALU
    ALU -->|"Two hexadecimal digits and sign"| HEX["Seven-segment displays"]
    FSM -->|"Display digit"| STATE["Separate seven-segment display"]
```

The archived top-level design, `GPU.bdf`, connects the base ALU. The archive also contains an alternate datapath with shifts, rotation and other operations, and a separate even/odd indicator. The lab-bench photo of Quartus shows the alternate datapath wired into the schematic. The hardware video demonstrates the board's display changing in response to button presses. The clip alone does not identify the programmed revision.

| FSM state | Base ALU operation |
|---|---|
| 0 | Add A and B, retaining the low eight bits |
| 1 | Subtract B from A and output magnitude with a separate negative flag |
| 2 | Invert A |
| 3–8 | NAND, NOR, AND, XOR, OR, XNOR |

Both operand registers and the ALU update on a rising edge. The ALU consumes the previously registered operands on that edge. Each operand register has an active-low asynchronous reset. The FSM has a separate active-high reset and holds its state when the step input is low.

## Open the project

1. Open [lab6.qpf](quartus/lab6.qpf) in a Quartus II installation that supports Cyclone II. The archived project was built with Quartus II 13.0 SP1.
2. Select revision `latch1` and confirm that `GPU` is the top-level entity. The saved device setting is `EP2C35F672C7`.
3. Run compilation. Before programming a board, supply or verify the DE2 pin assignments against your hardware. The archived QSF does not contain explicit board pin locations.

| Path | Contents |
|---|---|
| `quartus/` | VHDL, block diagrams, symbol files and Quartus project settings |
| `docs/` | Fitter and TimeQuest summaries from the archived build |
| `media/` | Board photo, Quartus schematic photo and hardware demo |

## Build evidence and limitations

The archived fitter reported **146 logic elements**, **34 registers**, and **57 pins**. The archived slow model reports **−4.158 ns setup slack** and **−1.631 ns minimum pulse-width slack** for `Clock`. The saved build did not achieve timing closure. The build was not independently rerun for this package.

- The project archive has no self-checking testbench.
- The eight-bit arithmetic path has no carry output.
- The saved pin configuration needs verification before reproducing the board demo.

Developed for COE328 Digital Systems at Toronto Metropolitan University.
