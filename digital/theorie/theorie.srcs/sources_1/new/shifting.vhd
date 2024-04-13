library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity shifting is
    Port (
        a: inout unsigned(2 downto 0);
        b: inout unsigned(2 downto 0);
        c: inout unsigned(2 downto 0);
        d: inout unsigned(2 downto 0)
    );
end shifting;

architecture Behavioral of shifting is

begin
    -- shift left logical (0 rechts toevoegen)
    a <= shift_left("111", 1);
    a <= "111" sll 1;
    -- shift right logical (0 links toevoegen)
    b <= shift_right("111", 1);
    b <= "111" srl 1;
    -- rol left (roteren)
    c <= rotate_left("001", 1);
    c <= "001" rol 1;
    -- rol right (roteren)
    d <= rotate_right("001", 1);
    d <= "001" ror 1;
end Behavioral;
