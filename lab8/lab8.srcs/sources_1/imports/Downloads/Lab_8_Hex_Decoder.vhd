-------------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: Toan Do
-- 
-- Create Date:  
-- Experiment Name: Priority Encoder in VHDL (Lab #8)
-- Design Name: Lab_8_Hex_Decoder
-- Project Name: Lab_8
-- Target Devices: xc7a35t-1cpg236c
--
-- Description: Design a Hex to Seven-segment Decoder using the VHDL with-select-when statement.
--				You may use the VHDL description written in Lab 7.
-------------------------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity lab_8_Hex_Decoder is
  Port ( B3, B2, B1, B0 : in STD_LOGIC;
	 a, b, c, d, e, f, g : out STD_LOGIC
    );
end lab_8_Hex_Decoder;

architecture behavioral of lab_8_Hex_Decoder is

signal BBBB : STD_LOGIC_VECTOR(3 DOWNTO 0);
signal segments : STD_LOGIC_VECTOR(1 to 7); 

begin

BBBB <= B3&B2&B1&b0;

with BBBB select
    segments <= "0000001"	when	"0000",
                "1001111"	when	"0001",
                "0010010"	when	"0010",
                "0000110"	when	"0011",
                "1001100"	when	"0100",
                "0100100"	when	"0101",
                "0100000"	when	"0110",
                "0001111"	when	"0111",
                "0000000"	when	"1000",
                "0000100"	when	"1001",
                "0001000"	when	"1010",
                "1100000"	when	"1011",
                "0110001"	when	"1100",
                "1000010"	when	"1101",
                "0110000"	when	"1110",
                "0111000"	when	"1111",
                "0000000"   when    others;
                
 a <= segments(1);
 b <= segments(2);
 c <= segments(3);
 d <= segments(4);
 e <= segments(5);
 f <= segments(6);
 g <= segments(7);

end behavioral;
