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

entity penc8to3 is
    Port ( A : in std_logic_vector(0 to 7) ;
           Y : out std_logic_vector(2 downto 0) ;
           Z : out std_logic 
		   );
end penc8to3;

architecture Behavioral of penc8to3 is

begin

    Y <= "111" when A(7) = '1' else
         "110" when A(6) = '1' else
         "101" when A(5) = '1' else
         "100" when A(4) = '1' else
         "011" when A(3) = '1' else
         "010" when A(2) = '1' else
         "001" when A(1) = '1' else
         "000";
    Z <= '0' when A = "00000000" else '1';

end Behavioral;
