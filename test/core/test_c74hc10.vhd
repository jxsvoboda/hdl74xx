--
-- c74hc10 test bench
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

entity test_c74hc10 is
end test_c74hc10;

architecture test_c74hc10_arch of test_c74hc10 is
    component c74hc10 is
        port (
	    -- A input for each NAND gate
	    A : in std_logic_vector(1 to 3);
	    -- B input for each NAND gate
	    B : in std_logic_vector(1 to 3);
	    -- C input for each NAND gate
	    C : in std_logic_vector(1 to 3);
	    -- Output from each NAND gate
	    Y : out std_logic_vector(1 to 3)
	);
    end component;

    -- A input for each NAND gate
    signal A : std_logic_vector(1 to 3);
    -- B input for each NAND gate
    signal B : std_logic_vector(1 to 3);
    -- C input for each NAND gate
    signal C : std_logic_vector(1 to 3);
    -- Output from each NAND gate
    signal Y : std_logic_vector(1 to 3);
    -- Test signal for comparison
    signal T : std_logic_vector(1 to 3);

begin
    process
    begin
	wait for 100 ns;
	write (output, "Starting test." & LF);

	-- Test with inputs 0s, 0s and 0s.
	A <= "000"; B <= "000"; C <= "000";
	wait for 100 ns;
	if Y /= "111" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 1s, 0s and 0s.
	A <= "111"; B <= "000"; C <= "000";
	wait for 100 ns;
	if Y /= "111" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 0s, 1s and 0s.
	A <= "000"; B <= "111"; C <= "000";
	wait for 100 ns;
	if Y /= "111" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 1s, 1s and 0s.
	A <= "111"; B <= "111"; C <= "000";
	wait for 100 ns;
	if Y /= "111" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 1s, 1s and 1s.
	A <= "111"; B <= "111"; C <= "111";
	wait for 100 ns;
	if Y /= "000" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with single bit set in A and 1s in B and C.
	A <= "000";
	B <= "111";
	C <= "111";
	T <= "111";
	for i in 1 to 3 loop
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

	-- Test with 1s in A and C and single bit set in B.
	A <= "111";
	B <= "000";
	C <= "111";
	T <= "111";
	for i in 1 to 3 loop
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

    c74hc10_pm : c74hc10 port map (
	A => A,
	B => B,
	C => C,
	Y => Y
    );

end test_c74hc10_arch;
