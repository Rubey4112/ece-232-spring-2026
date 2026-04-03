----------------------------------------------------------------------------------
-- Name: Toan Do
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity d_flipflop is
  Port (D, clk : in STD_LOGIC;
        Q : inout std_logic );
end d_flipflop;

architecture Behavioral of d_flipflop is

begin
    process(clk)
    begin
        if (rising_edge(clk)) then
            Q <= D;
        end if;
    end process;
end Behavioral;
