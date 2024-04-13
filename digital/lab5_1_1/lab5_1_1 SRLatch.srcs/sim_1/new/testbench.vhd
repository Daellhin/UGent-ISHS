library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity testbench is
end testbench;

architecture tb of testbench is
    -- inputs 
    signal S : std_logic;  
    signal R : std_logic;
     -- outputs
    signal Q: std_logic;
    signal Qbar: std_logic; 
begin
    latch : entity work.SR_latch_dataflow port map(
        S,R,Q,Qbar
    );
--    process begin
--        R <= '0'; S <= '0';
--        wait for 10 ns; S <= '1';
--        wait for 10 ns; S <= '0';
--        wait for 10 ns; R <= '1';
--        wait for 10 ns; R <= '0'; S <= '1';
--        wait for 10 ns; R <= '1'; S <= '0';
--        wait for 10 ns; R <= '0'; S <= '1';
--        wait for 10 ns; R <= '1'; S <= '0';
--        wait for 10 ns; S <= '1';
--        wait for 20 ns; R <= '0'; S <= '0';
--    end process;
     R <= '0', '1' after 30ns, '0' after 40ns, '1' after 50ns, '0' after 60ns, '1' after 70ns, '0' after 100ns;
     S <= '0', '1' after 10ns, '0' after 20ns, '1' after 40ns, '0' after 50ns, '1' after 60ns, '0' after 70ns, '1' after 80ns, '0' after 100ns;
end tb;
