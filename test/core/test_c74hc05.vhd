--
-- c74hc05 test bench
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

entity test_c74hc05 is
end test_c74hc05;

architecture test_c74hc05_arch of test_c74hc05 is
    component c74hc05 is
        port (
	    -- Input for each inverter
	    A : in std_logic_vector(1 to 6);
	    -- Output from each inverter
	    Y : out std_logic_vector(1 to 6)
	);
    end component;

    -- Input for each inverter
    signal A : std_logic_vector(1 to 6);
    -- Output from each inverter
    signal Y : std_logic_vector(1 to 6);
    -- Test signal for comparison
    signal T : std_logic_vector(1 to 6);

begin
    process
    begin
	wait for 100 ns;
	write (output, "Starting test." & LF);

	-- Test with inputs all zeros.
	A <= "000000";
	wait for 100 ns;
	if Y /= "ZZZZZZ" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs all ones.
	A <= "111111";
	wait for 100 ns;
	if Y /= "000000" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with single bit set.
	A <= "000000";
	T <= "ZZZZZZ";
	for i in 1 to 6 loop
	    A(i) <= '1';
	    T(i) <= '0';
	    wait for 100 ns;
	    if Y /= T then
		assert false
		    report "FAILURE"
		    severity failure;
	    end if;

	    A(i) <= '0';
	    T(i) <= 'Z';
	end loop;

	assert false
	    report "SUCCESS"
	    severity failure;
    end process;

    c74hc05_pm : c74hc05 port map (
	A => A,
	Y => Y
    );

end test_c74hc05_arch;
