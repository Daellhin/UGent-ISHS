library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decoder_74138_dataflow is
    Port ( x : in STD_LOGIC_VECTOR (2 downto 0);
           y : out STD_LOGIC_VECTOR (7 downto 0);
           g1 : in STD_LOGIC;
           g2a_n : in STD_LOGIC;
           g2b_n : in STD_LOGIC);
end decoder_74138_dataflow;

architecture Behavioral of decoder_74138_dataflow is
    component decoder_3to8_dataflow is
        Port ( x : in STD_LOGIC_VECTOR (2 downto 0);
               y : out STD_LOGIC_VECTOR (7 downto 0));
    end component;
    
    signal decod_out: std_logic_vector (7 downto 0);
    
begin
    DEC1: decoder_3to8_dataflow PORT MAP (
        x => x,
        y => decod_out
     );

    y(0) <= (not g1 or g2a_n or g2b_n) or not decod_out(0);
    y(1) <= (not g1 or g2a_n or g2b_n) or not decod_out(1);
    y(2) <= (not g1 or g2a_n or g2b_n) or not decod_out(2);
    y(3) <= (not g1 or g2a_n or g2b_n) or not decod_out(3);
    y(4) <= (not g1 or g2a_n or g2b_n) or not decod_out(4);
    y(5) <= (not g1 or g2a_n or g2b_n) or not decod_out(5);
    y(6) <= (not g1 or g2a_n or g2b_n) or not decod_out(6);
    y(7) <= (not g1 or g2a_n or g2b_n) or not decod_out(7);
end Behavioral;
