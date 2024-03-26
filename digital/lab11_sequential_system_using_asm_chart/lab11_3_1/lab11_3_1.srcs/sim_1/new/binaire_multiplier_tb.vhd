library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity binaire_multiplier_tb is
end binaire_multiplier_tb;

architecture Behavioral of binaire_multiplier_tb is
    signal a : STD_LOGIC_VECTOR (3 downto 0);
    signal b : STD_LOGIC_VECTOR (3 downto 0);
    signal clk: STD_LOGIC;
    signal start: STD_LOGIC;
    signal data_out : STD_LOGIC_VECTOR (7 downto 0);
begin
    multiplier: entity work.binaire_multiplier port map(
        a, b, clk, start, data_out
    );
    
    process begin
        loop
            clk <= '0';
            wait for 5ns;
            clk <= '1';
            wait for 5ns;
        end loop;
    end process;
    
    process begin
        start <= '1';
        a <= "0001";
        b <= "1111";
        wait for 15ns;
        start <= '0';
    end process;

end Behavioral;
