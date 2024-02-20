library ieee;
use ieee.std_logic_1164.all;

entity generic_binary_to_gray_tb is
end generic_binary_to_gray_tb;

architecture tb of generic_binary_to_gray_tb is
    -- inputs 
    signal binary : std_logic_vector(4 downto 0);  
     -- outputs
    signal gray: std_logic_vector(4 downto 0); 
begin
    -- connecting testbench signals with half_adder.vhd
    JC : entity work.generic_binary_to_gray
    generic map(n => 4) 
    port map (
       binary, gray
    );

    binary <= "10000";

end tb;
