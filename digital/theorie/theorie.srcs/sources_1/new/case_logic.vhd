library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity case_logic is
    port(
       input: in std_logic_vector(1 downto 0);
       output: out std_logic_vector(1 downto 0)
    );
end case_logic;

architecture Behavioral of case_logic is
begin
    process
    begin
        case input is
            when "00" => output <= "11";
            when "01"  => output <= "10";
            when "10"  => output <= "01";
            when others => output <= "00";
        end case;
    end process;
end Behavioral;
