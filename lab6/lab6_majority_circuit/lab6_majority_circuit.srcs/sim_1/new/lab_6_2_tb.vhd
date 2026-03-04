--------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: Craig Lorie
-- 
-- Create Date: 
-- Experiment Name: A Majority Circuit in VHDL (Lab #6)
-- Project Name: lab_6 - Behavioral
--
-- Description:	Test bench for Lab 6 (lab_6)
-- 				It tests all possible combinations of the inputs (000 through 111).
--				This is known as an "exhaustive test".
---------------------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;

entity lab_6_2_tb is
end lab_6_2_tb;

architecture behavior of lab_6_2_tb is

-- component declaration for unit under test
component lab_6_2 is
    Port ( A, B, C : in STD_LOGIC;
           F : out STD_LOGIC
		   );
end component;

-- signals declared for use in the testbench 
signal ABC_tb : STD_LOGIC_VECTOR(2 downto 0);
signal F_tb : STD_LOGIC;

begin
	-- instantiate the unit under test (uut)
	uut : lab_6_2 port map (
			A => ABC_tb(2),
			B => ABC_tb(1),
			C => ABC_tb(0),
			F => F_tb
		);
			
	stimuli : process
	begin
	
		ABC_tb <= "000";	-- 0
		wait for 10 ns;
		
		ABC_tb <= "001";	-- 1
		wait for 10 ns;
		
		ABC_tb <= "010";	-- 2
		wait for 10 ns;
		
		ABC_tb <= "011";	-- 3
		wait for 10 ns;
		
		ABC_tb <= "100";	-- 4
		wait for 10 ns;
		
		ABC_tb <= "101";	-- 5
		wait for 10 ns;
		
		ABC_tb <= "110";	-- 6
		wait for 10 ns;
		
		ABC_tb <= "111";	-- 7
		wait for 10 ns;
		
	end process stimuli;
	
end behavior;
