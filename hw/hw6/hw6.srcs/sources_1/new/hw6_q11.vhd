----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Toan Do
-- 
-- Create Date: 03/19/2026 11:39:02 PM
-- Design Name: 
-- Module Name: hw6_q11 - Behavioral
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

entity mux8to1 is
    Port ( D : in std_logic_vector(0 to 7);
           S : in std_logic_vector(2 downto 0);
           F : out std_logic 
		   );
end mux8to1;

architecture Behavioral of mux8to1 is

begin
    with S select
        F <= D(0) when "000",
             D(1) when "001",
             D(2) when "010",
             D(3) when "011",
             D(4) when "100",
             D(5) when "101",
             D(6) when "110",
             D(7) when "111",
             '0' when others;
end Behavioral;
