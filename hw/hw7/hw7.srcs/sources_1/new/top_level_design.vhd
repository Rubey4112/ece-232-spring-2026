----------------------------------------------------------------------------------
-- Company: 
-- Engineer: Toan Do
-- 
-- Create Date: 03/26/2026 11:47:53 PM
-- Design Name: Question #7
-- Module Name: top_level_design - Structural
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

entity top_level_design is
    port ( InA, InB : in STD_LOGIC_VECTOR(3 downto 0);
            LEDOut : out STD_LOGIC_VECTOR(15 downto 0) );
end top_level_design;

architecture Structural of top_level_design is

component Adder4bit is
    port( A, B : in STD_LOGIC_VECTOR(3 downto 0);
        Sum : out STD_LOGIC_VECTOR(3 downto 0));
end component;

component Decoder4to16 is
    port( X : in STD_LOGIC_VECTOR(3 downto 0);
        Y : out STD_LOGIC_VECTOR(0 to 15));
end component;

signal sig1 : STD_LOGIC_VECTOR(3 downto 0);

begin
    adder: Adder4bit port map(
        A => InA, B => InB, Sum => sig1 );
    decoder: Decoder4to16 port map(
        X => sig1, Y => LEDOut );
    
end Structural;
