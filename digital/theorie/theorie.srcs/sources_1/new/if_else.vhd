library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity if_else is
    port( 
        input: in std_logic_vector(1 downto 0);
        output: out std_logic_vector(2 downto 0)
    );
end if_else;

architecture Behavioral of if_else is

begin
    process begin
        if(input = "00" and input /= "00") then
           output <= "000";
        elsif(input >= "01" xor input <= "01") then
           output <= "000";
        elsif(not(input = "11")) then
           output <= "000";
        else 
            output <= "111";
        end if;
    end process; 
end Behavioral;