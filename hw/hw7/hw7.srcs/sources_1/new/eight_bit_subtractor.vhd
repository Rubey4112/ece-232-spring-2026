----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Toan Do
-- 
-- Create Date: 03/26/2026 11:14:33 PM
-- Design Name: Question #6
-- Module Name: subtractor8bit - Behavioral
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
use ieee.numeric_std.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity subtractor8bit is
    port ( A, B : in STD_LOGIC_VECTOR(7 downto 0);
            Diff : out STD_LOGIC_VECTOR(7 downto 0));
end subtractor8bit;

architecture Behavioral of subtractor8bit is
signal sA, sB, sDiff : signed(7 downto 0);
begin
    sA <= signed(A);
    sB <= signed(B);
    sDiff <= sA - sB;
    Diff <=  std_logic_vector(sDiff);

end Behavioral;
