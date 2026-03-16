-- VHDL description of an 2-bit Adder
-- using the overloaded addition operator
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_signed.all;

entity adder2bit is
    port ( A, B : in STD_LOGIC_VECTOR(1 downto 0);
           S : out STD_LOGIC_VECTOR(1 downto 0) );
end adder2bit;

architecture arithoperator of adder2bit is
begin
    S <= A + B;
end arithoperator;