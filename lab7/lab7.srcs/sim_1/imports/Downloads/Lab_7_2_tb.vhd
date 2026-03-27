--------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: Craig Lorie
-- 
-- Create Date:  
-- Experiment Name: Hex to Seven-segment Converter (Lab #7)
-- Project Name: Lab_7_2 - Behavioral
--
-- Description:	Test bench for the Hex to Seven-segment Converter (Lab_7_2).
--				It tests all possible combinations of the inputs (0000 through 1111).
--				This is known as an "exhaustive test".
---------------------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity lab_7_2_tb is
end lab_7_2_tb;

architecture behavior of lab_7_2_tb is

-- component declaration for device under test
component lab_7_2 is
    Port ( B3, B2, B1, B0 : in STD_LOGIC;
           a, b, c, d, e, f, g : out STD_LOGIC;
		   disp_right, disp_left, disp_midright, disp_midleft : out STD_LOGIC
		   );
end component;

-- signals declared for use in the testbench 
signal BBBB_tb : STD_LOGIC_VECTOR(3 downto 0) := "0000";
signal a_tb, b_tb, c_tb, d_tb, e_tb, f_tb, g_tb : STD_LOGIC;

begin
	-- instantiate the device under test (uut)
	dut : lab_7_2 port map (
			B3 => BBBB_tb(3),
			B2 => BBBB_tb(2),
			B1 => BBBB_tb(1),
			B0 => BBBB_tb(0),
			a => a_tb, 
			b => b_tb, 
			c => c_tb, 
			d => d_tb, 
			e => e_tb, 
			f => f_tb, 
			g => g_tb
		);

			
	stimuli : process
	begin
	
		wait for 10 ns;
		BBBB_tb <= BBBB_tb + 1;	-- increment test vector to next value.
		
	end process stimuli;
	
end behavior;
