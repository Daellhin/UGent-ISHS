library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sequence_detector_tb is
end sequence_detector_tb;

architecture Behavioral of sequence_detector_tb is
    -- input
    signal clk : std_logic;
    signal a: std_logic_vector(1 downto 0);
    signal reset: std_logic;
    -- output
    signal y: std_logic;
begin
    SD: entity work.sequence_detector port map(
        clk, a, reset, y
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
        -- Default: S0 => 0
        reset <= '0';
        a <= "00";
        wait for 10ns;
        -- S0 to S1: 11, 00 => 1
        a <= "11";
        wait for 10ns;
        a <= "00";
        wait for 10ns;
        -- S1 to S0: 01, 00 => 0
        a <= "01";
        wait for 10ns;
        a <= "00";
        wait for 10ns;
        -- S0 toggle: 10, 00 => 1
        a <= "10";
        wait for 10ns;
        a <= "00";
        wait for 10ns;
        -- S1 toggle: 01, 10, 00 => 0
        a <= "01";
        wait for 10ns;
        a <= "10";
        wait for 10ns;
        a <= "00";
        wait for 10ns;
        -- S0 toggle: 10, 00 => 1
        a <= "10";
        wait for 10ns;
        a <= "00";
        wait for 10ns;
        -- Reset: S0 => 0
        reset <= '1';
        wait for 10ns;
    end process;
end Behavioral;
