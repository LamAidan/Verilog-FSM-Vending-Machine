# FPGA Vending Machine
A four-state vending machine FSM implemented in SystemVerilog
and tested on a Basys 3 FPGA for an EE 301 course project at CSULB.

## Features
- Tracks credit using four states: 0¢, 5¢, 10¢, and 15¢
- Accepts nickels, dimes, and quarters toward a 20-cent item
- Generates dispense and change outputs
- Includes behavioral, dataflow, and structural implementations
- Uses a self-checking testbench to verify states and outputs
- Includes button debouncing and timed LED indicators

## Project Files
- Lab3DesignSource.v — behavioral FSM
- EE301DataFlow.v — dataflow FSM
- EE301StructuralVersions.v — structural FSM and supporting modules
- Lab3Vending_top.v — Basys 3 hardware wrapper
- Lab3SimulationSources.v — self-checking testbench
- Lab3Basys3_Master.xdc — board pin and clock constraints

## Tools
AMD Vivado, SystemVerilog, Digilent Basys 3 FPGA

## Running the Project
1. Create a Vivado project targeting the Basys 3 board.
2. Add the design files and set their File Type to SystemVerilog.
3. Add the testbench as a simulation source and set its File Type
   to SystemVerilog.
4. Add Lab3Basys3_Master.xdc as the constraints file.
5. Set Lab3SimulationSources as the simulation top and run simulation.
6. Set Lab3Vending_top as the design top.
7. Generate the bitstream and program the board.

The wrapper and testbench use the behavioral FSM.

## Board Controls
- SW1:SW0: 00 = nickel, 01 = dime, 10 = quarter, 11 = no coin
- Center button: insert selected coin
- Up button: reset
- LED0: dispense
- LED1: nickel change
- LED2: dime change
- LED4:LED3: current state

## Contributors
Aidan Lam, Alejandro Diaz, David Medina

## My Contribution
Implemented the behavioral, dataflow, and structural FSM designs
in SystemVerilog; developed the self-checking testbench, Basys 3
wrapper, and pin constraints; and performed simulation, hardware
testing, and project documentation.
