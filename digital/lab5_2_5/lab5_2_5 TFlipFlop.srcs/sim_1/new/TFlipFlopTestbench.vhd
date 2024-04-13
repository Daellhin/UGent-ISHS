library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TFlipFlopTestbench is
end TFlipFlopTestbench;

architecture Behavioral of TFlipFlopTestbench is
    -- inputs 
    signal clk : std_logic;  
    signal CE : std_logic;
    signal T: std_logic;
    signal R: std_logic;
    
     -- outputs
    signal Q: std_logic;
begin
    JC : entity work.TFlipFlop port map(
       clk,CE,T,R,Q
    );
    -- Test herhaald na 100ns
    process begin
        CE <= '1';
        CLK <= '0';
        R <= '1';
        T <= '0';
        wait for 10ns;
        -- Normaal toggelen
        T <= '1';
        CLK <= '1';
        wait for 10ns;
        CLK <= '0';
        wait for 10ns;
        T <= '1';
        CLK <= '1';
        wait for 10ns;
        CLK <= '0';
        wait for 10ns;
        T <= '1';
        CLK <= '1';
        wait for 10ns;
        CLK <= '0';
        T <= '0';
        wait for 10ns;
        -- Reset
        R <= '0';
        CLK <= '1';
        wait for 10ns;
        CLK <= '0';
        wait for 10ns;
        -- Disable
        R <= '1';
        CE <= '0';
        T <= '1';
        CLK <= '1';
        wait for 10ns;
        CLK <= '0';
    end process;
end Behavioral;
