--------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: 
-- 
-- Create Date: 
-- Experiment Name: Arithmetic and Logic Unit in VHDL (Lab #11)
-- Project Name: Lab_11
--
-- Description:	Testbench for the Hex to Seven-segment Decoder (Lab #11).
-- 				It tests ALL of the possible input combinations (0000 to 1111).
--				This is known as an "exhaustive test".
---------------------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;

entity lab_11_Hex_Decoder_tb is
end lab_11_Hex_Decoder_tb;

architecture behavior of lab_11_Hex_Decoder_tb is

-- component declaration for unit under test
component lab_11_Hex_Decoder is

-- *** specify PORT statement for Hex to Seven-segment Decoder. *** 

end component;

-- signal declaration

-- *** specify the signals needed in the test bench.  *** 

begin
	-- instantiate the unit device test (dut)
	
	-- *** specify the PORT MAP statement for the Device Under Test (DUT). *** 

			
	stimuli : process
	begin

	-- *** specify the test vectors here. *** 
	
		
	end process stimuli;
	
end behavior;
