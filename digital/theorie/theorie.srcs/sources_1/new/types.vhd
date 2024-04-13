library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity types is
    port(
        logic_a: inout std_logic_vector(1 downto 0);
        unsigned_a: inout unsigned(1 downto 0);
        integer_a: inout integer;
        boolean_a: inout boolean
    );
end types;

architecture Behavioral of types is

begin
    logic_a <= "11" and "01";
    --unsigned_a <= "01" + "1";
    unsigned_a <= "01" and "01";
    integer_a <= 1 + 1;
    boolean_a <= true >= true;
end Behavioral;
