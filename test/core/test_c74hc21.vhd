--
-- c74hc21 test bench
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

entity test_c74hc21 is
end test_c74hc21;

architecture test_c74hc21_arch of test_c74hc21 is
    component c74hc21 is
        port (
	    -- A input for each AND gate
	    A : in std_logic_vector(1 to 2);
	    -- B input for each AND gate
	    B : in std_logic_vector(1 to 2);
	    -- C input for each AND gate
	    C : in std_logic_vector(1 to 2);
	    -- D input for each AND gate
	    D : in std_logic_vector(1 to 2);
	    -- Output from each AND gate
	    Y : out std_logic_vector(1 to 2)
	);
    end component;

    -- A input for each AND gate
    signal A : std_logic_vector(1 to 2);
    -- B input for each AND gate
    signal B : std_logic_vector(1 to 2);
    -- C input for each AND gate
    signal C : std_logic_vector(1 to 2);
    -- D input for each AND gate
    signal D : std_logic_vector(1 to 2);
    -- Output from each AND gate
    signal Y : std_logic_vector(1 to 2);
    -- Test signal for comparison
    signal T : std_logic_vector(1 to 2);

begin
    process
    begin
	wait for 100 ns;
	write (output, "Starting test." & LF);

	-- Test with inputs 0s, 0s, 0s and 0s.
	A <= "00"; B <= "00"; C <= "00"; D <= "00";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 1s, 0s, 0s and 0s.
	A <= "11"; B <= "00"; C <= "00"; D <= "00";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 0s, 1s, 0s and 0s.
	A <= "00"; B <= "11"; C <= "00"; D <= "00";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 1s, 1s, 0s and 0s.
	A <= "11"; B <= "11"; C <= "00"; D <= "00";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 0s, 0s, 1s and 0s.
	A <= "00"; B <= "00"; C <= "11"; D <= "00";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 1s, 0s, 1s and 0s.
	A <= "11"; B <= "00"; C <= "11"; D <= "00";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 0s, 1s, 1s and 0s.
	A <= "00"; B <= "11"; C <= "11"; D <= "00";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 1s, 1s, 1s and 0s.
	A <= "11"; B <= "11"; C <= "11"; D <= "00";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 0s, 0s, 0s and 1s.
	A <= "11"; B <= "11"; C <= "11"; D <= "00";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 1s, 0s, 0s and 1s.
	A <= "11"; B <= "00"; C <= "00"; D <= "11";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 0s, 1s, 0s and 1s.
	A <= "00"; B <= "11"; C <= "00"; D <= "11";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 1s, 1s, 0s and 1s.
	A <= "11"; B <= "11"; C <= "00"; D <= "11";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 0s, 0s, 1s and 1s.
	A <= "00"; B <= "00"; C <= "11"; D <= "11";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 1s, 0s, 1s and 1s.
	A <= "11"; B <= "00"; C <= "11"; D <= "11";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 0s, 1s, 1s and 1s.
	A <= "00"; B <= "11"; C <= "11"; D <= "11";
	wait for 100 ns;
	if Y /= "00" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with inputs 1s, 1s, 1s and 1s.
	A <= "11"; B <= "11"; C <= "11"; D <= "11";
	wait for 100 ns;
	if Y /= "11" then
	assert false
	    report "FAIL"
	    severity failure;
	end if;

	-- Test with single bit set in A and 1s in B, C and D.
	A <= "00";
	B <= "11";
	C <= "11";
	D <= "11";
	T <= "00";
	for i in 1 to 2 loop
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

	-- Test with 1s in A, C and D and single bit set in B.
	A <= "11";
	B <= "00";
	C <= "11";
	D <= "11";
	T <= "00";
	for i in 1 to 2 loop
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

	-- Test with 1s in A, B and D and single bit set in C.
	A <= "11";
	B <= "11";
	C <= "00";
	D <= "11";
	T <= "00";
	for i in 1 to 2 loop
	    C(i) <= '1';
	    T(i) <= '1';
	    wait for 100 ns;
	    if Y /= T then
		assert false
		    report "FAILURE"
		    severity failure;
	    end if;

	    C(i) <= '0';
	    T(i) <= '0';
	end loop;

	-- Test with 1s in A, B and C and single bit set in D.
	A <= "11";
	B <= "11";
	C <= "11";
	D <= "00";
	T <= "00";
	for i in 1 to 2 loop
	    D(i) <= '1';
	    T(i) <= '1';
	    wait for 100 ns;
	    if Y /= T then
		assert false
		    report "FAILURE"
		    severity failure;
	    end if;

	    D(i) <= '0';
	    T(i) <= '0';
	end loop;

	assert false
	    report "SUCCESS"
	    severity failure;
    end process;

    c74hc21_pm : c74hc21 port map (
	A => A,
	B => B,
	C => C,
	D => D,
	Y => Y
    );

end test_c74hc21_arch;
