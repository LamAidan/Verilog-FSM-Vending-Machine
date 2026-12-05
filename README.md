# Verilog FSM Vending Machine
A four-state finite state machine that controls the purchase
of a 20-cent item. The machine accepts nickels, dimes, and
quarters and generates dispense and change outputs.

## Features
- Four credit states: 0¢, 5¢, 10¢, and 15¢
- Behavioral, dataflow, and structural Verilog implementations
- Self-checking testbench for state transitions and outputs
- Hardware implementation on a Basys 3 FPGA

## Hardware Controls
- Switches: select the coin type
- Pushbutton: insert the selected coin
- Reset button: reset the machine
- LEDs: display the current state, dispense signal, and change

## Tools
Verilog, Vivado, Basys 3 FPGA

## Verification
Describe the coin sequences tested, expected outputs,
and actual simulation and hardware results here.
