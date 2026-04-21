-------------------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: Toan Do
-- 
-- Create Date:  
-- Experiment Name: Finite State Machines in VHDL (Lab #10)
-- Design Name: Lab_10
-- Project Name: Lab_10 - Behavioral
-- Target Devices: xc7a35t-1cpg236c
--
-- Description:	Design a traffic-light controller Finite State Machine and implement it in VHDL.
--				A state diagram for the traffic-light controller is given in the lab manual.
--------------------------------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity lab_10 is

Port (
	carew, carns, rst, clk : in STD_LOGIC;
	nsg, nsy, nsr, ewg, ewy, ewr : out STD_LOGIC
);

end lab_10;

architecture behavioral of lab_10 is

	type state_type is (S0, S1, S2, S3);
	signal Qpresent, Qnext : state_type;

begin

	next_state : process (carew, carns, Qpresent)
	begin
		case Qpresent is
		when S0 =>
			if carew = '1' then
				Qnext <= S1;
			else
				Qnext <= S0;
			end if;
		when S1 =>
			Qnext <= S2;
		when S2 =>
			if carns = '1' then
				Qnext <= S3;
			else
				Qnext <= S2;
			end if;
		when S3 =>
			Qnext <= S0;
		end case;
	end process;


	state_reg : process (rst, clk)
	begin
		if rising_edge(clk) then
			if rst = '1' then
				Qpresent <= S0;
			else
				Qpresent <= Qnext;
			end if;
		end if;
	end process;


	state_action : process (Qpresent)
	begin
		case Qpresent is
			when S0 =>
				nsg <= '1'; nsy <= '0'; nsr <= '0';
				ewg <= '0'; ewy <= '0'; ewr <= '1';
			when S1 =>
				nsg <= '0'; nsy <= '1'; nsr <= '0';
				ewg <= '0'; ewy <= '0'; ewr <= '1';
			when S2 =>
				nsg <= '0'; nsy <= '0'; nsr <= '1';
				ewg <= '1'; ewy <= '0'; ewr <= '0';
			when S3 =>
				nsg <= '0'; nsy <= '0'; nsr <= '1';
				ewg <= '0'; ewy <= '1'; ewr <= '0';
		end case;
	end process;

end behavioral;
