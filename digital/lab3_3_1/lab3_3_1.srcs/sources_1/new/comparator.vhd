library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comparator is
    Port ( a : in STD_LOGIC_VECTOR (1 downto 0);
           b : in STD_LOGIC_VECTOR (1 downto 0);
           lt : out STD_LOGIC;
           gt : out STD_LOGIC;
           eq : out STD_LOGIC);
end comparator;

architecture Behavioral of comparator is
    component ROM_16x3 is port (
        ROM_addr : in std_logic_vector(3 downto 0);
        ROM_data : out std_logic_vector(2 downto 0));
    end component ROM_16x3;
    
    signal ROM_addrr: std_logic_vector(3 downto 0);
    signal ROM_data: std_logic_vector(2 downto 0);
begin
    ROM: ROM_16x3 port map(
         ROM_addrr,
         ROM_data
    );

    ROM_addrr <= b & a;
    lt <= ROM_data(0);
    gt <= ROM_data(1);
    eq <= ROM_data(2);
end Behavioral;
