--
-- c74hc51 test bench
--
-- Copyright 2026 Jiri Svoboda
--
-- Permission is hereby granted, free of charge, to any person obtaining
-- copy of this software and associated documentation files (the "Software"),
-- to deal in the Software without restriction, including without limitation
-- the rights to use, copy, modify, merge, publish, distribute, sublicense,
-- and/or sell copies of the Software, and to permit persons to whom the
-- Software is furnished to do so, subject to the following conditions:
--
-- The above copyright notice and this permission notice shall be included
-- in all copies or substantial portions of the Software.
--
-- THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS
-- OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
-- FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
-- THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
-- LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
-- FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
-- DEALINGS IN THE SOFTWARE.
--

library IEEE;
use IEEE.std_logic_1164.all;
use std.textio.all;

entity test_c74hc51 is
end test_c74hc51;

architecture test_c74hc51_arch of test_c74hc51 is
    component c74hc51 is
        port (
	    -- A input for AND-OR-INVERT gate 1
	    A1 : in std_logic;
	    -- B input for AND-OR-INVERT gate 1
	    B1 : in std_logic;
	    -- C input for AND-OR-INVERT gate 1
	    C1 : in std_logic;
	    -- D input for AND-OR-INVERT gate 1
	    D1 : in std_logic;
	    -- E input for AND-OR-INVERT gate 1
	    E1 : in std_logic;
	    -- F input for AND-OR-INVERT gate 1
	    F1 : in std_logic;
	    -- Output from AND-OR-INVERT gate 1
	    Y1 : out std_logic;

	    -- A input for AND-OR-INVERT gate 2
	    A2 : in std_logic;
	    -- B input for AND-OR-INVERT gate 2
	    B2 : in std_logic;
	    -- C input for AND-OR-INVERT gate 2
	    C2 : in std_logic;
	    -- D input for AND-OR-INVERT gate 2
	    D2 : in std_logic;
	    -- Output from AND-OR-INVERT gate 2
	    Y2 : out std_logic
	);
    end component;

    -- A input for AND-OR-INVERT gate 1
    signal A1 : std_logic;
    -- B input for AND-OR-INVERT gate 1
    signal B1 : std_logic;
    -- C input for AND-OR-INVERT gate 1
    signal C1 : std_logic;
    -- D input for AND-OR-INVERT gate 1
    signal D1 : std_logic;
    -- E input for AND-OR-INVERT gate 1
    signal E1 : std_logic;
    -- F input for AND-OR-INVERT gate 1
    signal F1 : std_logic;
    -- Output from AND-OR-INVERT gate 1
    signal Y1 : std_logic;

    -- A input for AND-OR-INVERT gate 2
    signal A2 : std_logic;
    -- B input for AND-OR-INVERT gate 2
    signal B2 : std_logic;
    -- C input for AND-OR-INVERT gate 2
    signal C2 : std_logic;
    -- D input for AND-OR-INVERT gate 2
    signal D2 : std_logic;
    -- Output from AND-OR-INVERT gate 2
    signal Y2 : std_logic;

begin
    process
    begin
	wait for 100 ns;
	write (output, "Starting test." & LF);

	-- Test gate 1 with inputs 0,0,0,0,0,0.
	A1 <= '0'; B1 <= '0'; C1 <= '0'; D1 <= '0'; E1 <= '0'; F1 <= '0';
	wait for 100 ns;
	if Y1 /= '1' then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test gate 1 with inputs 1,0,0,0,0,0.
	A1 <= '1'; B1 <= '0'; C1 <= '0'; D1 <= '0'; E1 <= '0'; F1 <= '0';
	wait for 100 ns;
	if Y1 /= '1' then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test gate 1 with inputs 1,1,0,0,0,0.
	A1 <= '1'; B1 <= '1'; C1 <= '0'; D1 <= '0'; E1 <= '0'; F1 <= '0';
	wait for 100 ns;
	if Y1 /= '1' then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test gate 1 with inputs 1,1,1,0,0,0.
	A1 <= '1'; B1 <= '1'; C1 <= '1'; D1 <= '0'; E1 <= '0'; F1 <= '0';
	wait for 100 ns;
	if Y1 /= '0' then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test gate 1 with inputs 0,0,0,1,0,0.
	A1 <= '0'; B1 <= '0'; C1 <= '0'; D1 <= '1'; E1 <= '0'; F1 <= '0';
	wait for 100 ns;
	if Y1 /= '1' then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test gate 1 with inputs 0,0,0,1,1,0.
	A1 <= '0'; B1 <= '0'; C1 <= '0'; D1 <= '1'; E1 <= '1'; F1 <= '0';
	wait for 100 ns;
	if Y1 /= '1' then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test gate 1 with inputs 0,0,0,1,1,1.
	A1 <= '0'; B1 <= '0'; C1 <= '0'; D1 <= '1'; E1 <= '1'; F1 <= '1';
	wait for 100 ns;
	if Y1 /= '0' then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test gate 2 with inputs 0,0,0,0
	A2 <= '0'; B2 <= '0'; C2 <= '0'; D2 <= '0';
	wait for 100 ns;
	if Y2 /= '1' then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test gate 2 with inputs 1,0,0,0
	A2 <= '1'; B2 <= '0'; C2 <= '0'; D2 <= '0';
	wait for 100 ns;
	if Y2 /= '1' then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test gate 2 with inputs 1,1,0,0
	A2 <= '1'; B2 <= '1'; C2 <= '0'; D2 <= '0';
	wait for 100 ns;
	if Y2 /= '0' then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test gate 2 with inputs 0,0,1,0
	A2 <= '0'; B2 <= '0'; C2 <= '1'; D2 <= '0';
	wait for 100 ns;
	if Y2 /= '1' then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test gate 2 with inputs 0,0,1,1
	A2 <= '0'; B2 <= '0'; C2 <= '1'; D2 <= '0';
	wait for 100 ns;
	if Y2 /= '0' then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	assert false
	    report "SUCCESS"
	    severity failure;
    end process;

    c74hc51_pm : c74hc51 port map (
	A1 => A1,
	B1 => B1,
	C1 => C1,
	D1 => D1,
	E1 => E1,
	F1 => F1,
	Y1 => Y1,

	A2 => A2,
	B2 => B2,
	C2 => C2,
	D2 => D2,
	Y2 => Y2
    );

end test_c74hc51_arch;
