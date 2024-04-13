library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity types_tb is
end types_tb;

architecture Behavioral of types_tb is
    signal logic_a: std_logic_vector(1 downto 0);
    signal unsigned_a: unsigned(1 downto 0);
    signal integer_a: integer;
    signal boolean_a: boolean;
begin
    TYPES: entity work.types port map(
        logic_a, unsigned_a, integer_a, boolean_a
    );

end Behavioral;
