--
-- 74HC373 8x transparent D-type latch with 3-state outputs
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

entity c74hc373 is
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
end c74hc373;

architecture c74hc373_arch of c74hc373 is
-- Need internal version of Q to implement 3-state outputs.
signal Qint : std_logic_vector(1 to 8);
begin
    process(D, LE)
    begin
	-- If LE is high, copy D to Qint,
	if LE = '1' then
	    Qint <= D;
	end if;
	-- otherwise Qint stays the same.
    end process;

    -- If nOE is low, enable output, otherwise disconnect output.
    Q <= Qint when nOE = '0' else "ZZZZZZZZ";

end c74hc373_arch;
