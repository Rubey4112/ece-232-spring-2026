-------------------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: 
-- 
-- Create Date: 
-- Experiment Name: Modulo-10 Counter in VHDL (Lab #9) 
-- Design Name: Lab_9_Modulo10Counter
-- Project Name: Lab_9 
--
-- Description:	Test bench for the Modulo-10 Counter (Lab #10).
--				The test bench should cover all test conditions (i.e. an "exhaustive" test).
--				The Modulo-10 counter counts from zero (0000) to nine (1001). 
--				The two inputs to the counter are Enable and Clock.
--				Your test bench simply needs to test whether or not the counter counts from zero to nine 
--				and then returns to zero, when the Enable signal is high, and does not count when the 
-- 				Enable signal is low.
--------------------------------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;

entity lab_9_Modulo10Counter_tb is
end lab_9_Modulo10Counter_tb;

architecture behavior of lab_9_Modulo10Counter_tb is

-- include the component declaration for the Modulo-10 counter (dut) here.

component lab_9_Modulo10Counter is
    Port(
        cnt_clk, cnt_en : in STD_LOGIC;
        cnt_out : inout STD_LOGIC_VECTOR(3 downto 0);
        cnt_tc: out STD_LOGIC
    );

end component;

-- include the signal declarations here. 
signal tb_tc, tb_clk, tb_en : STD_LOGIC := '0';
signal tb_out : STD_LOGIC_VECTOR(3 downto 0) := "0000";

begin

    dut : lab_9_Modulo10Counter port map (
        cnt_clk => tb_clk,
        cnt_en => tb_en,
        cnt_out => tb_out,
        cnt_tc => tb_tc
    );	
    
	Counter_simulation: process
	begin
	   tb_en <= '0';
	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
       tb_en <= '1';

	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
      tb_en <= '0';

	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
      tb_en <= '1';

	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	   
	   tb_clk <= '0';
	   wait for 20 ns;
	   tb_clk <= '1';
	   wait for 20 ns;
	
	

	end process Counter_simulation;
	
end behavior;
