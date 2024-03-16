library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity segmentV2 is
    Port (
        x : in STD_LOGIC_VECTOR (3 downto 0);
        clk_100MHz : in STD_LOGIC;
        locked: out std_logic;
        an: out STD_LOGIC_VECTOR(3 downto 0);
        seg: out STD_LOGIC_VECTOR(6 downto 0)
    );
end segmentV2;

architecture Behavioral of segmentV2 is
    signal s_clk_5MHZ: std_logic;
    signal count: integer := 0;
    signal s_clk_500HZ: std_logic;
    component clk_5MHz port(
      clk_out1          : out    std_logic;
      locked            : out    std_logic;
      clk_in1           : in     std_logic
     );
    end component;
begin
    CLK: clk_5MHZ port map (
        s_clk_5MHZ, locked, clk_100MHZ
    );
    
    sevensegment : entity work.bcdto7segment_dataflow
        port map (
        clk_500Hz => s_clk_500HZ,
        x => x,
        an => an,
        seg => seg
    ); 
    
    process(s_clk_5MHz)
    begin
        if rising_edge(s_clk_5MHz) then
            if count = 9999 then
                count <= 0;
                s_clk_500HZ <= not s_clk_500HZ;
            else
                count <= count + 1;
            end if;
        end if;
    end process;

end Behavioral;
