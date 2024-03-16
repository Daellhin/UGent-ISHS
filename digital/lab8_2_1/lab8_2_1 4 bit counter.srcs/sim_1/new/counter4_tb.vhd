library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity counter4_tb is
end counter4_tb;

architecture Behavioral of counter4_tb is
    -- inputs 
    signal clk_100MHz: std_logic := '0';
    signal reset: std_logic := '0';
    signal enable: std_logic := '1';
    -- outputs
    signal locked: std_logic;
    signal an: STD_LOGIC_VECTOR(3 downto 0);
    signal seg: STD_LOGIC_VECTOR(6 downto 0);
begin
    counter4 : entity work.counter4
    port map (
        clk_100MHz, reset, enable, locked, an, seg
    ); 
    process begin
        reset <= '0';
        enable <= '1';
        loop
            clk_100MHZ <= '1';
            wait for 1ns;
            clk_100MHZ <= '0';
            wait for 1ns;
        end loop;
    end process;


end Behavioral;
