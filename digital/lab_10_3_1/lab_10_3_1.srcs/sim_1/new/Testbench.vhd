library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Testbench is
--  Port ( );
end Testbench;

architecture Behavioral of Testbench is
-- signals
SIGNAL clk, reset : STD_LOGIC := '0'; -- Initialize clk and reset
SIGNAL count : STD_LOGIC_VECTOR (2 DOWNTO 0);
TYPE state_type IS (S0, S1, S2, S3, S4, S5, S6, S7);

-- component
COMPONENT specific_counts_counter
    PORT(
        clk : in STD_LOGIC;
        reset : in STD_LOGIC;
        count : out STD_LOGIC_VECTOR (2 downto 0)
        );
END COMPONENT;

begin
-- Instantiate component
sd: specific_counts_counter PORT MAP (
    clk => clk,
    reset => reset,
   count => count
);

-- Clock process
clk_process : PROCESS
BEGIN
    while now < 10000 ns loop  -- Simulation duration
        clk <= '0';
        wait for 5 ns;
        clk <= '1';
        wait for 5 ns;
    end loop;
    wait;
END PROCESS;

-- Test process
test_process : PROCESS
BEGIN
    -- Initial reset
    reset <= '1';  
    wait for 10 ns;
    reset <= '0';

    -- Test reset after some clock cycles
    wait for 50 ns;  -- Wait for some clock cycles
    reset <= '1';  
    wait for 10 ns;
    reset <= '0'; 
    wait for 50 ns;
END PROCESS;

end Behavioral;
