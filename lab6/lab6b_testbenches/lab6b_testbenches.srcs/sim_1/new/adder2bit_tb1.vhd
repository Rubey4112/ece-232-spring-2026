----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Toan Do
-- 
-- Create Date: 03/12/2026 09:12:24 PM
-- Design Name: 
-- Module Name: adder2bit_tb1 - Behavioral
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

entity adder2bit_tb1 is
--  Port ( );
end adder2bit_tb1;

architecture Behavioral of adder2bit_tb1 is

component adder2bit is 
    port ( A, B : in STD_LOGIC_VECTOR(1 downto 0);
           S : out STD_LOGIC_VECTOR(1 downto 0) );
end component;

signal A_tb, B_tb : std_logic_vector(1 downto 0);
signal S_tb : std_logic_vector(1 downto 0);

begin

    dut : adder2bit port map (
        A => A_tb,
        B => B_tb,
        S => S_tb
    );
    
    test : process
    begin
   
        A_tb <= "00";
        B_tb <= "00";
        wait for 10 ns;
        A_tb <= "01";
        B_tb <= "00";
        wait for 10 ns;
        A_tb <= "10";
        B_tb <= "00";
        wait for 10 ns;
        A_tb <= "11";
        B_tb <= "00";
        wait for 10 ns;
        A_tb <= "00";
        B_tb <= "01";
        wait for 10 ns;
        A_tb <= "01";
        B_tb <= "01";
        wait for 10 ns;
        A_tb <= "10";
        B_tb <= "01";
        wait for 10 ns;
        A_tb <= "11";
        B_tb <= "01";
        wait for 10 ns;
        A_tb <= "00";
        B_tb <= "10";
        wait for 10 ns;
        A_tb <= "01";
        B_tb <= "10";
        wait for 10 ns;
        A_tb <= "10";
        B_tb <= "10";
        wait for 10 ns;
        A_tb <= "11";
        B_tb <= "10";
        wait for 10 ns;
        A_tb <= "00";
        B_tb <= "11";
        wait for 10 ns;
        A_tb <= "01";
        B_tb <= "11";
        wait for 10 ns;
        A_tb <= "10";
        B_tb <= "11";
        wait for 10 ns;
        A_tb <= "11";
        B_tb <= "11";
        wait for 10 ns;
        
    end process test;

end Behavioral;
