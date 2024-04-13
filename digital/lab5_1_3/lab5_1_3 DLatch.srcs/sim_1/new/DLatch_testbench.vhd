library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DLatch_testbench is
end DLatch_testbench;

architecture Behavioral of DLatch_testbench is
    -- inputs 
    signal Enable : std_logic;  
    signal D : std_logic;
     -- outputs
    signal Q: std_logic;
    signal Qbar: std_logic;
begin
    Dlatch : entity work.DLatch port map(
        Enable,D,Q,Qbar
    );
    
    D <= '0', '1' after 10ns, '0' after 30ns, '1' after 40ns, '0' after 60ns, '1' after 70ns, '0' after 80ns, '1' after 100ns, '0' after 110ns;
    Enable <= '0', '1' after 20ns, '0' after 50ns, '1' after 90ns, '0' after 130ns;
end Behavioral;
