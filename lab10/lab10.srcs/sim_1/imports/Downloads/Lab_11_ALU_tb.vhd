--------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: 
-- 
-- Create Date: 
-- Experiment Name: Arithmetic and Logic Unit in VHDL (Lab #11)
-- Project Name: Lab_11
--
-- Description:	Test bench for the Arithmetic and Logic Unit (Lab #11)
-- 				The test vectors to be used are specified in the lab.
---------------------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity lab_11_alu_tb is
end lab_11_alu_tb;

architecture behavior of lab_11_alu_tb is

-- component declaration for unit under test
component lab_11_ALU is

Port (
	A, B : in SIGNED(3 downto 0);
	Sel : in STD_LOGIC_VECTOR(2 downto 0);
	Result : inout SIGNED(3 downto 0);
	Z, N : out STD_LOGIC
);

end component;

signal A_tb, B_tb : SIGNED(3 downto 0);
signal Sel_tb : STD_LOGIC_VECTOR(2 downto 0);
signal Result_tb : SIGNED(3 downto 0);
signal Z_tb, N_tb : STD_LOGIC;

begin
	dut : lab_11_ALU port map (
		A => A_tb,
		B => B_tb,
		Sel => Sel_tb,
		Result => Result_tb,
		Z => Z_tb,
		N => N_tb
	);
	
	stimuli : process
	begin

	-- AND
	Sel_tb <= "000"; 
	A_tb <= "0101";
	B_tb <= "0100";
	wait for 10 ns;
	A_tb <= "0000";
	B_tb <= "1111";
	wait for 10 ns;

	-- OR
	Sel_tb <= "001"; 
	A_tb <= "0101";
	B_tb <= "0100";
	wait for 10 ns;
	A_tb <= "0000";
	B_tb <= "1111";
	wait for 10 ns;

	-- NAND
	Sel_tb <= "010"; 
	A_tb <= "0101";
	B_tb <= "0100";
	wait for 10 ns;
	A_tb <= "0000";
	B_tb <= "1111";
	wait for 10 ns;

	-- NOR
	Sel_tb <= "011"; 
	A_tb <= "0101";
	B_tb <= "0100";
	wait for 10 ns;
	A_tb <= "0000";
	B_tb <= "1111";
	wait for 10 ns;

	-- XOR
	Sel_tb <= "100"; 
	A_tb <= "0101";
	B_tb <= "0100";
	wait for 10 ns;
	A_tb <= "0000";
	B_tb <= "1111";
	wait for 10 ns;

	-- XNOR
	Sel_tb <= "101"; 
	A_tb <= "0101";
	B_tb <= "0100";
	wait for 10 ns;
	A_tb <= "0000";
	B_tb <= "1111";
	wait for 10 ns;

	-- Addition
	Sel_tb <= "110"; 
	A_tb <= "0101";
	B_tb <= "0100";
	wait for 10 ns;
	A_tb <= "0000";
	B_tb <= "1111";
	wait for 10 ns;
	A_tb <= "1111";
	B_tb <= "0000";
	wait for 10 ns;
	A_tb <= "1001";
	B_tb <= "1000";
	wait for 10 ns;

	-- Subtraction
	Sel_tb <= "111"; 
	A_tb <= "0101";
	B_tb <= "0100";
	wait for 10 ns;
	A_tb <= "0000";
	B_tb <= "1111";
	wait for 10 ns;
	A_tb <= "1111";
	B_tb <= "0000";
	wait for 10 ns;
	A_tb <= "1001";
	B_tb <= "1000";
	wait for 10 ns;

		
	end process stimuli;
	
end behavior;
