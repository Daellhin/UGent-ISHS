library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity priority_encoder_3x8_behavioral is
    Port ( v : in STD_LOGIC_VECTOR (7 downto 0);
           en_in_n : in STD_LOGIC;
           y : out STD_LOGIC_VECTOR (2 downto 0);
           en_out : out STD_LOGIC;
           gs : out STD_LOGIC);
end priority_encoder_3x8_behavioral;

architecture Behavioral of priority_encoder_3x8_behavioral is

begin
    process(v) begin
--        if v(0) = '-' then
--            y(0) <= '1';
--        end if;
        if and v then
            y(0) <= '1';
        end if;
    end process;

end Behavioral;
