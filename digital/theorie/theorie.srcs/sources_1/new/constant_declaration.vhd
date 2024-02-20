library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity constant_declaration is
    port(
        output: out std_logic_vector(2 downto 0)
    );
	constant demo2: std_logic := '1';
end constant_declaration;

architecture Behavioral of constant_declaration is
	constant demo1: std_logic := '1';
begin
    process
        constant demo0: std_logic := '0';
    begin
        output <= demo2 & demo1 & demo0;
    end process;
end Behavioral;