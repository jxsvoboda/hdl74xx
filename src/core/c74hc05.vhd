--
-- 74HC05 6x inverter with open-drain outputs core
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

entity c74hc05 is
    port (
	-- Input for each inverter
	A : in std_logic_vector(1 to 6);
	-- Output from each inverter
	Y : out std_logic_vector(1 to 6)
    );
end c74hc05;

architecture c74hc05_arch of c74hc05 is
begin

    process(A)
    begin
	-- Output is either low or high impedance.
	for i in 1 to 6 loop
	    if A(i) = '1' then
		Y(i) <= '0';
	    else
		Y(i) <= 'Z';
	    end if;
	end loop;
    end process;

end c74hc05_arch;
