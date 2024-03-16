library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pulse_generator is
    Port ( reset : in STD_LOGIC;
           enable : in STD_LOGIC;
           clk_100MHZ: in STD_LOGIC;
           o : out STD_LOGIC;
           lock : out STD_LOGIC);
end pulse_generator;

architecture Behavioral of pulse_generator is
    signal s_clk_5MHZ: STD_LOGIC;
    signal counter : integer := 0;
    signal o_i : STD_LOGIC := '0';
    component clk_5MHz port(
      clk_out1          : out    std_logic;
      locked            : out    std_logic;
      clk_in1           : in     std_logic
     );
    end component;
begin
    CLK: clk_5MHZ port map (
        s_clk_5MHZ, lock, clk_100MHZ
    );
    
    process(s_clk_5MHz)
    begin
        if rising_edge(s_clk_5MHz) then
            if counter = 4999999 then
                counter <= 0;
                o_i <= not o_i;
            else
                counter <= counter + 1;
            end if;
        end if;
    end process;
    o <= o_i;
end Behavioral;
