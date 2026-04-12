------------------------------------------------------------------------------------------------------------
-- Course: ECE 232 - Digital System Design Lab
-- Author: 
-- 
-- Create Date:  
-- Experiment Name: Modulo-10 Counter in VHDL (Lab #9)
-- Design Name: Lab_9_Top_Level_Design
-- Project Name: Lab_9
-- Target Devices: xc7a35t-1cpg236c
--
-- Description: Create the top-level design using Structural VHDL.
--				The design includes a Modulo-10 Counter and an Hex to Seven-segment Decoder.
--				The Modulo-10 Counter and Hex to Seven-segment Decoder are described in separate VHDL files.
------------------------------------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity lab_9_Top_Level_Design is
    Port ( 
           -- Insert your code here.
		   top_clk, top_en : in STD_LOGIC;
            top_tc: out STD_LOGIC;
            top_a, top_b, top_c, top_d, top_e, top_f, top_g : out std_logic;
		   disp_right, disp_left, disp_midright, disp_midleft : out STD_LOGIC
		   ); 
end lab_9_Top_Level_Design;

architecture structural of lab_9_Top_Level_Design is

-- Insert your component and signal declarations here.
component lab_9_Modulo10Counter is
    Port(
        cnt_clk, cnt_en : in STD_LOGIC;
        cnt_out : inout STD_LOGIC_VECTOR(3 downto 0);
        cnt_tc: out STD_LOGIC
    );

end component;

component lab_9_Hex_Decoder is

-- *** specify PORT statement for Hex to Seven-segment Decoder. *** 
    Port ( BCD_value : in STD_LOGIC_VECTOR(3 downto 0);
           a, b, c, d, e, f, g : out STD_LOGIC;
		   disp_right, disp_left, disp_midright, disp_midleft : out STD_LOGIC
		   );
end component;


signal sig_cout : std_logic_vector(3 downto 0);

begin


mod10counter : lab_9_Modulo10Counter port map (
        cnt_clk => top_clk,
        cnt_en => top_en,
        cnt_out => sig_cout,
        cnt_tc => top_tc
    );	

hexDec : lab_9_Hex_Decoder port map (
			BCD_value => sig_cout,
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
