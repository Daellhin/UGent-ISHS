library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity calc_even_parity_procedure is
	port(
        ain : in STD_LOGIC_VECTOR (7 downto 0);
        parity : out STD_LOGIC
    );
end calc_even_parity_procedure;

architecture Behavioral of calc_even_parity_procedure is
    procedure calc_even_parity(
        signal ain : in STD_LOGIC_VECTOR (7 downto 0);
        signal parity : out STD_LOGIC
    ) is
        variable pbit : std_logic := '0';
    begin
        for i in 0 to 7 loop 
            pbit := pbit xor ain(i);
        end loop;
        parity <= pbit;
    end calc_even_parity;

begin
    process(ain)
    begin
        calc_even_parity(ain, parity);
    end process;

end Behavioral;
