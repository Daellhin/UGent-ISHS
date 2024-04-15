library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bus_reader is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           set : in STD_LOGIC;
           address_data_bus : in STD_LOGIC_VECTOR(7 downto 0);
           data: out STD_LOGIC_VECTOR(7 downto 0);
           done : out STD_LOGIC);
end bus_reader;

architecture Behavioral of bus_reader is

begin


end Behavioral;
