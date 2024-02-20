library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity for_logic is
    port( 
        input: in std_logic_vector(2 downto 0);
        output: out std_logic_vector(2 downto 0)
    );
end for_logic;

architecture Behavioral of for_logic is

begin
    process 
       variable a: std_logic_vector(2 downto 0);
    begin
        for i in 0 to 15 loop
            a := a + 1;
        end loop;
        output <= a;
    end process;
end Behavioral;