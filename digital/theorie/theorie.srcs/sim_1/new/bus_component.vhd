library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bus_component is
    generic(rom: std_logic);
    Port(
        enable: in std_logic;
        bus_s: buffer std_logic_vector(1 downto 0)
    );
end bus_component;

architecture Behavioral of bus_component is
begin
    bus_s <= rom&"1" when enable='1' else "ZZ";
end Behavioral;
