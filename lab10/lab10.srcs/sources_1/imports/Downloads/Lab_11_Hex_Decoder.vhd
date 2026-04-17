--------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: 
-- 
-- Create Date:  
-- Experiment Name: Arithmetic and Logic Unit in VHDL (Lab #11)
-- Design Name: Lab_11_Hex_Decoder
-- Project Name: Lab_11
-- Target Devices: xc7a35t-1cpg236c
--
-- Description: Design a Hex to Seven-segment Decoder using the VHDL with-select-when statement.
--				You may use the VHDL description written in Lab 7 (BCD to Seven-segment Converter in VHDL).
---------------------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity lab_11_Hex_Decoder is
  
Port ( B : in STD_LOGIC_VECTOR(3 downto 0);  
	Seg : out STD_LOGIC_VECTOR(1 to 7)
);

end lab_11_Hex_Decoder;

architecture behavioral of lab_11_Hex_Decoder is
begin

with B select
	seg <=		"0000001" 	when "0000",	-- 0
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
