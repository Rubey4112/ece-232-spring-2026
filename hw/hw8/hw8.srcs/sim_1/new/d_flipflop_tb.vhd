----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/02/2026 10:12:31 PM
-- Design Name: 
-- Module Name: d_flipflop_tb - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity d_flipflop_tb is
--  Port ( );
end d_flipflop_tb;

architecture Behavioral of d_flipflop_tb is

component d_flipflop is
    Port (D, clk : in STD_LOGIC;
        Q : inout std_logic );
end component;

signal D_tb, clk_tb, Q_tb : STD_LOGIC;

begin
    dut : d_flipflop port map (
        D => D_tb,
        clk => clk_tb,
        Q => Q_tb
    );
    
    test : process 
    begin
        clk_tb <= '0';
        D_tb <= '0';
        wait for 5 ns;
        D_tb <= '1';
        wait for 5 ns;
        clk_tb <= '1';
        wait for 2 ns;
        D_tb <= '0';
        wait for 3 ns;
        clk_tb <= '0';
        wait for 10 ns;
        clk_tb <= '1';
        wait;
    end process test;

end Behavioral;