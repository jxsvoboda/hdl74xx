74xx series integrated circuits in VHDL
=======================================
Copyright 2026 Jiri Svoboda

This is an attempt to create an implementation of 74xx series of logic
chips in VHDL. Firstly, as an exercise in VHDL. Secondly, to make it
possible to desing 74xx-based circuits in VHDL and verify them in
simulation. For good measure, we will only use synthesiable VHDL
so that the circuits can also be synthesized.

Compiling
---------
You need Linux or similar OS with GHDL and GNU Make.
Simply type:

    $ make

This builds all the units and the test binaries.

Running tests
-------------
Simply run the individual test_xxx binaries. Typically, the output must
be verified manually for correctness.
