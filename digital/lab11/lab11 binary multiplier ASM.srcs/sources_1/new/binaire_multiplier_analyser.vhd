library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity binaire_multiplier_analyser is
    Port ( 
        a : in STD_LOGIC_VECTOR (3 downto 0);
        b : in STD_LOGIC_VECTOR (3 downto 0);
        clk: in STD_LOGIC;
        start: in STD_LOGIC;
        data_out : out STD_LOGIC_VECTOR (7 downto 0);
        done: out std_logic;
        a_out : out STD_LOGIC_VECTOR (3 downto 0);
        b_out : out STD_LOGIC_VECTOR (3 downto 0);
        clk_out: out STD_LOGIC;
        start_out: out STD_LOGIC
    );
end binaire_multiplier_analyser;

architecture Behavioral of binaire_multiplier_analyser is
begin
    multiplier: entity work.binaire_multiplier port map(
        a, b, clk, start, data_out, done
    );
    a_out <= a;
    b_out <= b;
    clk_out <= clk;
    start_out <= start;
end Behavioral;
