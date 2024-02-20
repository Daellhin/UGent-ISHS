library ieee;
use ieee.std_logic_1164.all;

entity johnson_counter_tb is
end johnson_counter_tb;

architecture tb of johnson_counter_tb is
    -- inputs 
    signal CLK : std_logic := '0';  
    signal EN : std_logic;
     -- outputs
    signal Q: std_logic_vector(3 downto 0); 
begin
    -- connecting testbench signals with half_adder.vhd
    JC : entity work.johnson_counter port map (
       CLK, EN, Q
    );
    EN <= '1';
    
    process(CLK)
    begin
      CLK<= not CLK after 10ns;
    end process;
end tb;
