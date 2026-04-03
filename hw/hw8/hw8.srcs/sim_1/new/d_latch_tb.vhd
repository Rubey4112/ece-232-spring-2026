----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/02/2026 10:13:26 PM
-- Design Name: 
-- Module Name: d_latch_tb - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity d_latch_tb is
--  Port ( );
end d_latch_tb;

architecture Behavioral of d_latch_tb is

component d_latch is
    Port (D, En : in STD_LOGIC;
        Q : inout std_logic );
end component;

signal D_tb, En_tb, Q_tb : STD_LOGIC;

begin
    dut : d_latch port map (
        D => D_tb,
        En => En_tb,
        Q => Q_tb
    );
    
    test : process 
    begin
        En_tb <= '0';
        D_tb <= '0';
        wait for 10 ns;
        En_tb <= '0';
        D_tb <= '1';
        wait for 10 ns;
        En_tb <= '1';
        wait for 10 ns;
        En_tb <= '0';
        wait for 10 ns;
        D_tb <= '0';
        wait for 20 ns;
        D_tb <= '1';
        wait for 20 ns;
        D_tb <= '0';
        En_tb <= '1';
        wait for 10 ns;
        En_tb <= '0';
        D_tb <= '1';
        wait;
    end process test;

end Behavioral;
