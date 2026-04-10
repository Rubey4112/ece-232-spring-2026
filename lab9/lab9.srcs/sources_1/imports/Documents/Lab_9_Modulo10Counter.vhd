------------------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: 
-- 
-- Create Date:  
-- Experiment Name: Modulo-10 Counter in VHDL (Lab #9)
-- Design Name: Lab_9_Modulo10Counter
-- Project Name: Lab_9 
-- Target Devices: xc7a35t-1cpg236c
--
-- Description: This is the design of the Modulo-10 counter.
--				The design uses a PROCESS statement to describe the counter.
--				
--				This is one of two components used in the top-level design.
-- 
-- Basys 3 Board resources used to test this component:
--				1 slider switch for the counter enable input.
--				1 push button switch for the counter clock input.
-- 				1 seven-segment display for the count value.
-- 				1 LED for the terminal count signal.
------------------------------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_unsigned.all;
-- Insert additional package(s) here.

entity lab_9_Modulo10Counter is
-- Insert your PORT statement here.
Port(
    cnt_clk, cnt_en : in STD_LOGIC := '0';
    cnt_out : inout STD_LOGIC_VECTOR(3 downto 0) := "0000" ;
    cnt_tc: out STD_LOGIC := '0'
);
end lab_9_Modulo10Counter;


architecture behavioral of lab_9_Modulo10Counter is

-- Insert signal declarations here.  (if needed)

begin
    process(cnt_clk)
    begin
        if (rising_edge(cnt_clk)) then
            if cnt_out = "1001" then
                cnt_out <= "0000";
            else
                cnt_out <= cnt_out + cnt_en;
            end if;
        end if;
    end process;
    
 
    
    cnt_tc <= '1' when cnt_out = "1001" else
              '0';
end behavioral;
