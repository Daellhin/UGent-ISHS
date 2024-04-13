library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity shifting_tb is
end shifting_tb;

architecture Behavioral of shifting_tb is
    signal a: unsigned(2 downto 0);
    signal b: unsigned(2 downto 0);
    signal c: unsigned(2 downto 0);
    signal d: unsigned(2 downto 0);
begin
    SHIFTING: entity work.shifting port map(
        a,b,c,d
    );
end Behavioral;
