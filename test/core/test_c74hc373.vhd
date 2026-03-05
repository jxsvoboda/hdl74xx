--
-- c74hc373 test bench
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

entity test_c74hc373 is
end test_c74hc373;

architecture test_c74hc373_arch of test_c74hc373 is
    component c74hc373 is
        port (
	    -- Latch input
	    D : in std_logic_vector(1 to 8);
	    -- Latch enable
	    LE : in std_logic;
	    -- Negated output enable
	    nOE : in std_logic;
	    -- Latch output
	    Q : out std_logic_vector(1 to 8)
	);
    end component;

    -- Latch input
    signal D : std_logic_vector(1 to 8);
    -- Latch input prototype
    signal D0 : std_logic_vector(1 to 8);
    -- Latch enable
    signal LE : std_logic;
    -- Negated output enable
    signal nOE : std_logic;
    -- Latch output
    signal Q : std_logic_vector(1 to 8);
    -- Test output
    signal T : std_logic_vector(1 to 8);

begin
    process
    begin
	wait for 100 ns;
	write (output, "Starting test." & LF);

	-- Test transparent mode.
	D <= "00000000"; LE <= '1'; nOE <= '0';
	wait for 100 ns;
	if Q /= "00000000" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	T <= "00000000";
	for i in 1 to 8 loop
	    -- Set just one bit.
	    D(i) <= '1';
	    T(i) <= '1';
	    wait for 100 ns;
	    if Q /= T then
		assert false
		    report "FAILURE"
		    severity failure;
	    end if;

	    -- Reset the bit.
	    D(i) <= '0';
	    T(i) <= '0';
	end loop;

	-- Test latch mode.
	D0 <= "00000000"; LE <= '1'; nOE <= '0';
	wait for 100 ns;
	if Q /= "00000000" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	T <= "00000000";
	for i in 1 to 8 loop
	    D0(i) <= '1';
	    T(i) <= '1';
	    wait for 100 ns;

	    -- Latch in new value.
	    LE <= '1';
	    D <= D0;
	    wait for 100 ns;

	    -- Hold the current input.
	    LE <= '0';
	    wait for 100 ns;

	    -- Change the input
	    D <= not D0;
	    wait for 100 ns;

	    -- Output must still be the same.
	    if Q /= T then
		assert false
		    report "FAILURE"
		    severity failure;
	    end if;

	    D0(i) <= '0';
	    T(i) <= '0';
	end loop;

	-- Test high impedance mode.
	nOE <= '1';
        wait for 100 ns;
	if Q /= "ZZZZZZZZ" then
	    assert false
	        report "FAILURE"
	        severity failure;
	end if;

	assert false
	    report "SUCCESS"
	    severity failure;
    end process;

    c74hc373_pm : c74hc373 port map (
	D => D,
	LE => LE,
	nOE => nOE,
	Q => Q
    );

end test_c74hc373_arch;
