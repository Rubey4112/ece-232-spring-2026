--------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: 
-- 
-- Create Date:  
-- Experiment Name: A Majority Circuit in VHDL (Lab #6)
-- Design Name: Lab_6_2
-- Project Name: Lab_6_2 - Behavioral
-- Target Devices: xc7a35t-1cpg236c
--
-- Description: Design a 3-input Majority circuit using the VHDL signal assignment statement.
--				The circuit will be described using a Product of Sums expression.
--				The expression will be written in terms of the input ports (A, B, and C).
--				The expression will be assigned to the output port (F).
---------------------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity lab_6_2 is
    Port ( A, B, C : in STD_LOGIC;
           F : out STD_LOGIC
		   );
end lab_6_2;

architecture behavioral of lab_6_2 is
begin


F <= (A or B) and (A or C) and (B or C);

end behavioral;
