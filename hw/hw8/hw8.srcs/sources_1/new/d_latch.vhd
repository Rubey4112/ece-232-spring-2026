----------------------------------------------------------------------------------
-- Name: Toan Do
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity d_latch is
  Port (D, En : in STD_LOGIC;
        Q : inout std_logic );
end d_latch;

architecture Behavioral of d_latch is

begin
    with En select
        Q <= D when '1',
             Q when '0',
             '0' when others;

end Behavioral;
