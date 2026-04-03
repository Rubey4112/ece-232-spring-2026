------------------------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: 
-- 
-- Create Date:  
-- Experiment Name: Priority Encoder in VHDL (Lab #8)
-- Design Name: Lab_8_Top_Level_Design
-- Project Name: Lab_8
-- Target Devices: xc7a35t-1cpg236c
--
-- Description: Create the top-level design using Structural VHDL.
--				The design includes a 16-to-4 Priority Encoder and an Hex to Seven-segment Decoder.
--				The Priority Encoder and Hex to Seven-segment Decoder are described in separate VHDL files.
------------------------------------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity lab_8_Top_Level_Design is
    Port ( 
           top_in : in std_logic_vector(0 to 15);
           top_a, top_b, top_c, top_d, top_e, top_f, top_g : out std_logic;
	       top_valid : out std_logic;
		   disp_right, disp_left, disp_midright, disp_midleft : out STD_LOGIC
		   );
 
-- Insert your code here.
  
end lab_8_Top_Level_Design;

architecture structural of lab_8_Top_Level_Design is

component lab_8_Priority_Encoder is
   Port ( ENC_in : in STD_LOGIC_VECTOR(0 to 15);
          ENC_out : out STD_LOGIC_VECTOR(3 downto 0);
		  ENC_valid : out STD_LOGIC
		  );
end component;

component lab_8_Hex_Decoder is

-- *** specify PORT statement for Hex to Seven-segment Decoder. *** 
    Port ( B3, B2, B1, B0 : in STD_LOGIC;
           a, b, c, d, e, f, g : out STD_LOGIC
		   );
end component;

signal hex_val : std_logic_vector(3 downto 0);

begin

    pEnc : lab_8_Priority_Encoder port map (
        ENC_in => top_in,
        ENC_out => hex_val,
        ENC_valid => top_valid
    );
    
    hexDec : lab_8_Hex_Decoder port map (
			B3 => hex_val(3),
			B2 => hex_val(2),
			B1 => hex_val(1),
			B0 => hex_val(0),
			a => top_a, 
			b => top_b, 
			c => top_c, 
			d => top_d, 
			e => top_e, 
			f => top_f, 
			g => top_g
		);

disp_right <= '0';		-- turn the seven-segment display on
disp_left <= '1';		-- turn the seven-segment display off
disp_midright <= '1';	-- turn the seven-segment display off
disp_midleft <= '1';	-- turn the seven-segment display off 

end structural;
