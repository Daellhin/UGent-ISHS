library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

library UNISIM;
use UNISIM.VComponents.all;

Entity bcdto7segment_dataflow Is
port(
        clk_500Hz: in std_logic;
		x 	: in STD_LOGIC_VECTOR(3 downto 0);
		an 	: out STD_LOGIC_VECTOR(3 downto 0);
		seg : out STD_LOGIC_VECTOR(6 downto 0)
	);
end bcdto7segment_dataflow;

Architecture behavior of bcdto7segment_dataflow Is
    signal x_i: STD_LOGIC_VECTOR(3 downto 0);
begin
    x_i <= 
        std_logic_vector(to_unsigned(to_integer(unsigned(x)) / 10, 4))
        when clk_500Hz = '0' else
        std_logic_vector(to_unsigned(to_integer(unsigned(x)) mod 10, 4));

    an(3) <= '1';
    an(2) <= '1';
    an(1) <= clk_500Hz;
    an(0) <= not clk_500Hz;
    
	seg(0) <= (x_i(2) and not(x_i(1)) and not(x_i(0))) or (not(x_i(3)) and not(x_i(2)) and not(x_i(1)) and x_i(0));
    seg(1) <= (x_i(2) and not(x_i(1)) and x_i(0)) or (x_i(2) and x_i(1) and not(x_i(0)));
    seg(2) <= (not(x_i(2)) and x_i(1) and not(x_i(0)));
    seg(3) <= (x_i(2) and not(x_i(1)) and not(x_i(0))) or (x_i(2) and x_i(1) and x_i(0)) or (not(x_i(3)) and not(x_i(2)) and not(x_i(1)) and x_i(0));
    seg(4) <= x_i(0) or (x_i(2) and not(x_i(1)));
    seg(5) <= (not(x_i(3)) and not(x_i(2)) and x_i(0)) or (x_i(1) and x_i(0)) or (not(x_i(3)) and not(x_i(2)) and x_i(1));
    seg(6) <= (not(x_i(3)) and not(x_i(2)) and not(x_i(1))) or (x_i(2) and x_i(1) and x_i(0));
end behavior;