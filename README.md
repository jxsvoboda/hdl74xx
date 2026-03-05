74xx series integrated circuits in VHDL
=======================================
Copyright 2026 Jiri Svoboda

This is an attempt to create an implementation of 74xx series of logic
chips in VHDL. Firstly, as an exercise in VHDL. Secondly, to make it
possible to desing 74xx-based circuits in VHDL and verify them in
simulation. For good measure, we will only use synthesiable VHDL
so that the circuits can also be synthesized.

List of implemented integrated circuits
---------------------------------------
  * 74HC00 4x 2-input NAND
  * 74HC02 4x 2-input NOR
  * 74HC04 6x inverter
  * 74HC05 6x inverter with open-drain outputs
  * 74HC10 3x 3-input NAND
  * 74HC21 2x 4-input AND
  * 74HC32 4x 2-input OR
  * 74HC373 8x transparent D-type latch with 3-state outputs
  * 74HC51 2x2-input, 2x3-input AND-OR-INVERT
  * 74HC86 4x 2-input XOR

Compiling
---------
You need Linux or similar OS with GHDL and GNU Make.
Simply type:

    $ make

This builds all the units and the test binaries.

Running tests
-------------
Simply type:

    $ make tests

This should succeed and make should return zero exit code. Repeated invocation
should say there is nothing to do. Note that the test binaries stop
with assertion failure - this is normal, because it is the only way to
terminate the simulation. If the test is successful, it prints SUCCESS.
The makefile parses this output and it ignores the actual exit value from
test binaries.

