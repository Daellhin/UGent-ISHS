library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity generic_binary_to_gray is
    generic(n: positive:=5);
    Port (
        binary : in STD_LOGIC_VECTOR (n downto 0);
        gray : out STD_LOGIC_VECTOR (n downto 0)
    );
end generic_binary_to_gray;

architecture Behavioral of generic_binary_to_gray is
begin
    process(binary) begin
        for i in 0 to n-1 loop
            gray(i) <= binary(i) xor binary(i+1);
        end loop;
        gray(n) <= binary(n);
    end process;
end Behavioral;
