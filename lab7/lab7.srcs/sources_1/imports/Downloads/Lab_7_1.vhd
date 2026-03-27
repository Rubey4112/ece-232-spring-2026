--------------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: 
-- 
-- Create Date:  
-- Experiment Name: BCD to Seven-segment Converter (Lab #7)
-- Design Name: Lab_7_1
-- Project Name: Lab_7_1 - Behavioral
-- Target Devices: xc7a35t-1cpg236c
--
-- Description:	Design a BCD to Seven-segment converter using the VHDL signal assignment statement.
--				A Boolean expression will be assigned to the output signal (port) for each
--				segment in the display.  Each Boolean expression corresponds to a
--				combinational logic circuit.
---------------------------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity lab_7_1 is
    Port ( B3, B2, B1, B0 : in STD_LOGIC;
           a, b, c, d, e, f, g : out STD_LOGIC;
		   disp_right, disp_left, disp_midright, disp_midleft : out STD_LOGIC
		   );
end lab_7_1;

architecture behavioral of lab_7_1 is
begin

-- Insert your code here.
a <= (not(B3) and not(B2) and not(B1) and B0) or (B2 and not(B1) and not(B0));
b <= (B2 and not(B1) and B0) or (B2 and B1 and not(B0));
c <= not(B2) and B1 and not(B0);
d <= (B2 and not(B1) and not(B0)) or (B2 and B1 and B0) or (not(B3) and not(B2) and not(B1) and B0);
e <= B0 or (B2 and not(B1));
f <= (not(B3) and not(B2) and B0) or (not(B2) and B1) or (B1 and B0);
g <= (not(B3) and not(B2) and not(B1)) or (B2 and B1 and B0);


disp_right <= '0';		-- turn the seven-segment display on
disp_left <= '1';		-- turn the seven-segment display off
disp_midright <= '1';	-- turn the seven-segment display off
disp_midleft <= '1';	-- turn the seven-segment display off 

end behavioral;
