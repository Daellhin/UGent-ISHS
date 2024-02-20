library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity function_block is
    port(
        clock: in std_logic;
        input: in std_logic_vector(1 downto 0);
        output: out std_logic
    );
end function_block;

architecture Behavioral of function_block is
    function and_function(a: std_logic; b: std_logic) return std_logic is
    begin
        return a and b;
    end function;
begin
    output <= and_function(input(1), input(0));
end Behavioral; 
