--------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: Craig Lorie
-- 
-- Create Date: 
-- Experiment Name: Modulo-10 Counter in VHDL (Lab #9)
-- Design Name: Lab_9_Hex_Decoder
-- Project Name: Lab_9
-- Target Devices: xc7a35t-1cpg236c
--
-- Description:	Design a Hex to Seven-segment decoder using the VHDL 'with select when' statement.
--				The input is a 4-bit Binary Coded Decimal (BCD) value.
--				The output is a 7-bit value, one bit for each of the outputs (a through g).
--				Use the truth tabel for the decoder when writing the VHDL description.
---------------------------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity lab_9_Hex_Decoder is
    Port ( BCD_value : in STD_LOGIC_VECTOR(3 downto 0);
           a, b, c, d, e, f, g : out STD_LOGIC;
		   disp_right, disp_left, disp_midright, disp_midleft : out STD_LOGIC
		   );
end lab_9_Hex_Decoder;

architecture behavioral of lab_9_Hex_Decoder is
signal segments : STD_LOGIC_VECTOR(1 to 7); 

begin

a <= segments(1);
b <= segments(2);
c <= segments(3);
d <= segments(4);
e <= segments(5);
f <= segments(6);
g <= segments(7);

disp_right <= '0';		-- turn the seven-segment display on
disp_left <= '1';		-- turn the seven-segment display off
disp_midright <= '1';	-- turn the seven-segment display off
disp_midleft <= '1';	-- turn the seven-segment display off 

with BCD_value select
	segments <=		"0000001" 	when "0000",	-- 0
					"1001111"	when "0001",	-- 1
					"0010010"	when "0010",	-- 2
					"0000110"	when "0011",	-- 3
					"1001100"	when "0100",	-- 4
					"0100100"	when "0101",	-- 5
					"0100000"	when "0110",	-- 6
					"0001111"	when "0111",	-- 7
					"0000000"	when "1000",	-- 8
					"0000100"	when "1001",	-- 9
					"0001000"	when "1010",	-- A
					"1100000"	when "1011",	-- B
					"0110001"	when "1100",	-- C
					"1000010"	when "1101",	-- D
					"0110000"	when "1110",	-- E
					"0111000"	when "1111",	-- F					
					"0000000"	when others;	-- default

end behavioral;
