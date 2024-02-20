library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity event_logic is
    port(
        clock: in std_logic;
        input: in std_logic_vector(1 downto 0);
        output1, output2: out std_logic_vector(1 downto 0)
    );
end event_logic;

architecture Behavioral of event_logic is
begin
    process(clock)
    begin
        if (clock'event and clock = '1') then
            output1 <= "00";
        end if;
    end process;
    
    -- compactere manier
    process(clock)
    begin
        -- of falling_edge
        if (rising_edge(clock)) then
            output2 <= "00";
        end if;
    end process;
end Behavioral;
