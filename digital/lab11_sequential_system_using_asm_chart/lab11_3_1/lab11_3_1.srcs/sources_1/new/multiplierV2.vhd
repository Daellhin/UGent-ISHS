library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity multiplierV2 is
    Port ( a : in STD_LOGIC_VECTOR (3 downto 0);
       b : in STD_LOGIC_VECTOR (3 downto 0);
       clk: in STD_LOGIC;
       start: in STD_LOGIC;
       data_out : out STD_LOGIC_VECTOR (7 downto 0);
       done: out std_logic);
end multiplierV2;

architecture Behavioral of multiplierV2 is

begin


end Behavioral;
