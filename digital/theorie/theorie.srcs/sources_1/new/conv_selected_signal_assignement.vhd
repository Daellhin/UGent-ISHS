library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity conv_selected_signal_assignement is
    port( 
        input: in std_logic_vector(1 downto 0);
        output: out std_logic_vector(1 downto 0)
    );
end conv_selected_signal_assignement;

architecture arch of conv_selected_signal_assignement is
    
begin
    with CONV_INTEGER(input) select output <=
        "00" when 0 | 1,
        "01" when 2,
        "11" when others;
end arch;