library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pulse_generator_tb is
end pulse_generator_tb;

architecture Behavioral of pulse_generator_tb is
    signal reset :  STD_LOGIC;
    signal enable : STD_LOGIC;
    signal clk_100MHZ: STD_LOGIC;
    signal o :  STD_LOGIC;
    signal lock :  STD_LOGIC;
    
    component pulse_generator Port( 
        reset : in STD_LOGIC;
        enable : in STD_LOGIC;
        clk_100MHZ: in STD_LOGIC;
        o : out STD_LOGIC;
        lock : out STD_LOGIC
    );
    end component;
begin
    PG: pulse_generator port map(
        reset, enable, clk_100MHZ, o, lock
    );
    
    process begin
        enable <= '1';
        reset <= '0';
        
        loop
            clk_100MHZ <= '0';
            wait for 10ns;
            clk_100MHZ <= '1';
            wait for 10ns;
        end loop;
    end process;
end Behavioral;
