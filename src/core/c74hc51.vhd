--
-- 74HC51 2x2-input, 2x3-input AND-OR-INVERT core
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

entity c74hc51 is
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
end c74hc51;

architecture c74hc51_arch of c74hc51 is
begin

    Y1 <= not ((A1 and B1 and C1) or (D1 and E1 and F1));
    Y2 <= not ((A2 and B2) or (C2 and D2));

end c74hc51_arch;
