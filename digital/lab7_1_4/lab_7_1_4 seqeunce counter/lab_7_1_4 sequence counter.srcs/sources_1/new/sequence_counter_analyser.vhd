library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sequence_counter_analyser is
  Port ( clk : in STD_LOGIC;
         enable : in STD_LOGIC;
         reset : in STD_LOGIC;
         clk_o : out STD_LOGIC;
         enable_o : out STD_LOGIC;
         reset_o : out STD_LOGIC;
         data_out : out STD_LOGIC_vector(2 downto 0)
  );
end sequence_counter_analyser;

architecture Behavioral of sequence_counter_analyser is

begin
    SC : entity work.sequence_counter port map(
        clk, enable, reset, data_out
    );
    clk_o <= clk;
    enable_o <= enable;
    reset_o <= reset;
end Behavioral;
