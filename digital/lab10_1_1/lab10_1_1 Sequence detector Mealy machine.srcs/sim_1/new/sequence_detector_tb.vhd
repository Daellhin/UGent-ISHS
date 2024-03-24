library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sequence_detector_tb is
end sequence_detector_tb;

architecture Behavioral of sequence_detector_tb is
    -- inputs 
    signal clk : std_logic;
    signal a: std_logic;
    signal reset: std_logic;
    -- outputs
    signal count: std_logic_vector(3 downto 0);
    signal y: std_logic;
begin
    SD: entity work.sequence_detector Port map(
        clk,a,reset,count, y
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
        a <= '0';
        reset <= '0';
        wait for 10ns;
        a <= '1';
        wait for 10ns;
        a <= '0';
        wait for 10ns;
        a <= '1';
        wait for 10ns;
        a <= '0';
        wait for 10ns;
        a <= '1';
        wait for 10ns;
        a <= '0';
        reset <= '1';
        wait for 10ns;
    end process;

end Behavioral;
