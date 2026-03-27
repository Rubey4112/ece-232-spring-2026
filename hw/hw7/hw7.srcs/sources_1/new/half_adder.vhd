----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Toan Do
-- 
-- Create Date: 03/26/2026 11:14:33 PM
-- Design Name: Question #5
-- Module Name: half_adder - Behavioral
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

entity half_adder is
    port ( A, B : in STD_LOGIC;
            Sum, Cout : out STD_LOGIC );
end half_adder;

architecture Behavioral of half_adder is

begin
    Sum <= A xor B;
    Cout <= A and B;
end Behavioral;
