library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bus_tester is
end bus_tester;

architecture Behavioral of bus_tester is
    signal bus_s: std_logic_vector(1 downto 0);
    signal enable1: std_logic;
    signal enable2: std_logic;
begin
    COMP1: entity work.bus_component 
        generic map('0')
        port map(enable1, bus_s);
    
    COMP2: entity work.bus_component
        generic map('1')
        port map(enable2, bus_s);
    
    process begin
        bus_s <= "01";
        enable1 <= '1';
        enable2 <= '0';
        wait for 20ns;
        enable1 <= '0';
        enable2 <= '1';
        wait for 20ns;
    end process;
end Behavioral;
