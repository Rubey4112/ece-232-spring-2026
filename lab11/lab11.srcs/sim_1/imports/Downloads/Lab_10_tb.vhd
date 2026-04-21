--------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: Craig Lorie, Toan Do
-- 
-- Create Date:  
-- Experiment Name: Finite State Machines in VHDL (Lab #10)
-- Project Name: Lab_10 - Behavioral
--
-- Description:	Test bench for the traffic-light controller FSM (Lab_10).
--				Use one PROCESS statement to generate a periodic clock signal.
--				Use a second PROCESS statement to set/clear the reset signal, and the 
--				two controller inputs (tb_carew and tb_carns).
---------------------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;

entity lab_10_tb is
end lab_10_tb;

architecture behavior of lab_10_tb is

-- component declaration for unit under test
component lab_10 is

Port (
	carew, carns, rst, clk : in STD_LOGIC;
	nsg, nsy, nsr, ewg, ewy, ewr : out STD_LOGIC
);

end component;

signal tb_carew, tb_carns, tb_rst, tb_clk : STD_LOGIC;
signal tb_nsg, tb_nsy, tb_nsr, tb_ewg, tb_ewy, tb_ewr : STD_LOGIC;

begin
	-- instantiate the unit under test (uut)
	uut : lab_10 port map (
		carew => tb_carew,
		carns => tb_carns,
		rst => tb_rst,
		clk => tb_clk,
		nsg => tb_nsg,
		nsy => tb_nsy,
		nsr => tb_nsr,
		ewg => tb_ewg,
		ewy => tb_ewy,
		ewr => tb_ewr
	);

			
	clock_signal : process
	begin
	
		tb_clk <= '0';
		wait for 20 ns;
		tb_clk <= '1';
		wait for 20 ns;
		
	end process clock_signal;
	
	inputs : process 
	begin
		tb_carew <= '0';
		tb_carns <= '0';
		tb_rst <= '1';
		wait for 40 ns;
		tb_rst <= '0';
		wait for 10 ns;

		tb_carew <= '0';
		wait for 40 ns;
		tb_carew <= '1';
		wait for 40 ns;

		tb_carew <= '0';
		tb_carns <= '0';
		wait for 40 ns;
		tb_carns <= '1';
		wait for 40 ns;

		tb_carew <= '0';
		tb_carns <= '1';
		wait for 40 ns;
		tb_carew <= '1';
		tb_carns <= '1';
		wait for 40 ns;

		tb_carns <= '0';
		tb_carew <= '1';
		wait for 40 ns;
		tb_carns <= '1';
		tb_carew <= '1';
		wait for 40 ns;


	-- Specify the values for the reset signal to reset the controller.
	-- Then specify the values for the controller inputs to simulate its behavior.
	
	end process inputs;
	
end behavior;
