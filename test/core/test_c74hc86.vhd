--
-- c74hc86 test bench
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

entity test_c74hc86 is
end test_c74hc86;

architecture test_c74hc86_arch of test_c74hc86 is
    component c74hc86 is
        port (
	    -- A input for each XOR gate
	    A : in std_logic_vector(1 to 4);
	    -- B input for each XOR gate
	    B : in std_logic_vector(1 to 4);
	    -- Output from each XOR gate
	    Y : out std_logic_vector(1 to 4)
	);
    end component;

    -- A input for each XOR gate
    signal A : std_logic_vector(1 to 4);
    -- B input for each XOR gate
    signal B : std_logic_vector(1 to 4);
    -- Output from each XOR gate
    signal Y : std_logic_vector(1 to 4);
    -- Test signal for comparison
    signal T : std_logic_vector(1 to 4);

begin
    process
    begin
	wait for 100 ns;
	write (output, "Starting test." & LF);

	-- Test with inputs 0s and 0s.
	A <= "0000"; B <= "0000";
	wait for 100 ns;
	if Y /= "0000" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 1s and 0s.
	A <= "1111"; B <= "0000";
	wait for 100 ns;
	if Y /= "1111" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 0s and 1s.
	A <= "0000"; B <= "1111";
	wait for 100 ns;
	if Y /= "1111" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 1s and 1s.
	A <= "1111"; B <= "1111";
	wait for 100 ns;
	if Y /= "0000" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with single bit set in A and 0s in B.
	A <= "0000";
	B <= "0000";
	T <= "0000";
	for i in 1 to 4 loop
	    A(i) <= '1';
	    T(i) <= '1';
	    wait for 100 ns;
	    if Y /= T then
		assert false
		    report "FAILURE"
		    severity failure;
	    end if;

	    A(i) <= '0';
	    T(i) <= '0';
	end loop;

	-- Test with 0s in A and single bit set in B.
	A <= "0000";
	B <= "0000";
	T <= "0000";
	for i in 1 to 4 loop
	    B(i) <= '1';
	    T(i) <= '1';
	    wait for 100 ns;
	    if Y /= T then
		assert false
		    report "FAILURE"
		    severity failure;
	    end if;

	    B(i) <= '0';
	    T(i) <= '0';
	end loop;

	-- Test with single bit set in A and 1s in B.
	A <= "0000";
	B <= "1111";
	T <= "1111";
	for i in 1 to 4 loop
	    A(i) <= '1';
	    T(i) <= '0';
	    wait for 100 ns;
	    if Y /= T then
		assert false
		    report "FAILURE"
		    severity failure;
	    end if;

	    A(i) <= '0';
	    T(i) <= '1';
	end loop;

	-- Test with 1s in A and single bit set in B.
	A <= "1111";
	B <= "0000";
	T <= "1111";
	for i in 1 to 4 loop
	    B(i) <= '1';
	    T(i) <= '0';
	    wait for 100 ns;
	    if Y /= T then
		assert false
		    report "FAILURE"
		    severity failure;
	    end if;

	    B(i) <= '0';
	    T(i) <= '1';
	end loop;

	assert false
	    report "SUCCESS"
	    severity failure;
    end process;

    c74hc86_pm : c74hc86 port map (
	A => A,
	B => B,
	Y => Y
    );

end test_c74hc86_arch;
