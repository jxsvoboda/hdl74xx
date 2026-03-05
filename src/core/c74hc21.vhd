--
-- 74HC21 2x 4-input AND core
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

entity c74hc21 is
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
end c74hc21;

architecture c74hc21_arch of c74hc21 is
begin

    Y <= A and B and C and D;

end c74hc21_arch;
