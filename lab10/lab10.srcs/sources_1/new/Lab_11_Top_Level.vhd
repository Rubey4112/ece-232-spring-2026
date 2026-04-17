----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/17/2026 10:38:58 AM
-- Design Name: 
-- Module Name: Lab_11_Top_Level - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity lab_11_Top_Level is
Port (
    top_A, top_B : in SIGNED(3 downto 0);
	top_Sel : in STD_LOGIC_VECTOR(2 downto 0);
	top_Z, top_N : out STD_LOGIC;
    top_Seg : out STD_LOGIC_VECTOR(1 to 7)
);
end lab_11_Top_Level;



architecture Behavioral of lab_11_Top_Level is

component lab_11_ALU is

Port (
	A, B : in SIGNED(3 downto 0);
	Sel : in STD_LOGIC_VECTOR(2 downto 0);
	Result : inout SIGNED(3 downto 0);
	Z, N : out STD_LOGIC
);

end component;

component lab_11_Hex_Decoder is

Port ( 
    B : in STD_LOGIC_VECTOR(3 downto 0);  
	Seg : out STD_LOGIC_VECTOR(1 to 7)
);

end component;

signal alu_result : STD_LOGIC_VECTOR(3 downto 0);

begin

alu : lab_11_ALU  port map (
    A => top_A,
    B => top_B,
    Sel => top_Sel,
    Result => signed(alu_result),
    Z => top_Z,
    N => top_N
);

hex_dec : lab_11_Hex_Decoder port map (
    B => alu_result,
    Seg => top_Seg
);

end Behavioral;
