library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity rejection is
end rejection;

architecture Behavioral of rejection is
	signal a: std_logic;
    signal b: std_logic;
begin
	b <= reject 2 ns inertial a after 0 ns;

	process begin
        a <= '1';
        wait for 5 ns;
        a <= '0';
        wait for 3 ns;
        a <= '1';
        wait for 1 ns;
        a <= '0';
        wait for 1 ns;
    end process;
end behavioral;