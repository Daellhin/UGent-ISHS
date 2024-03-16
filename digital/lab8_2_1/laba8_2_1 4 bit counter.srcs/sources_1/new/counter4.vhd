library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity counter4 is
port(
        clk_100MHz: in std_logic;
        reset: in std_logic;
        enable: in std_logic;
        locked: out std_logic;
		an: out STD_LOGIC_VECTOR(3 downto 0);
		seg: out STD_LOGIC_VECTOR(6 downto 0)
	);
end counter4;

architecture Behavioral of counter4 is
    signal s_clk_5MHz: std_logic;
    signal s_clk_500Hz: std_logic;
    signal s_clk_1Hz: std_logic;
    signal count_500Hz: integer := 0;
    signal count_1Hz: integer := 0;
    signal Q1: std_logic_vector(3 downto 0);
    signal Q2: std_logic_vector(3 downto 0);
    signal enable_second: std_logic;
    signal THRESH0: std_logic;
    
    component clk_5MHz port(
      clk_out1 : out std_logic;
      locked : out std_logic;
      clk_in1 : in std_logic
     );
    end component;
    
    component c_counter_binary_0 PORT (
        CLK : in std_logic;
        CE : in std_logic;
        SCLR : in std_logic;
        THRESH0 : out std_logic;
        Q : out std_logic_vector(3 downto 0) 
      );
    end component;
begin
    CLK: clk_5MHZ port map (
        s_clk_5MHz, locked, clk_100MHz
    );
    
    C1 : c_counter_binary_0
      PORT MAP (
        CLK => s_clk_1Hz,
        CE => enable,
        SCLR => reset,
        THRESH0 => THRESH0,
        Q => Q1
      );
    enable_second <= enable and THRESH0;
    C2 : c_counter_binary_0
      PORT MAP (
        CLK => s_clk_1Hz,
        CE => enable_second,
        SCLR => reset,
        THRESH0 => open,
        Q => Q2
    );
    
    sevensegment : entity work.bcdto7segment_dataflow
    port map (
         s_clk_500Hz, Q1, Q2, an, seg
    );

    BCD_clock_divider: process(s_clk_5MHz)
    begin
        if rising_edge(s_clk_5MHz) then
            if count_500Hz = 9999 then
                count_500Hz <= 0;
                s_clk_500Hz <= not s_clk_500Hz;
            else
                count_500Hz <= count_500Hz + 1;
            end if;
        end if;
    end process;

    Counter_clock_divider: process(s_clk_500Hz)
    begin
        if rising_edge(s_clk_500Hz) then
            if count_1Hz = 249 then
                count_1Hz <= 0;
                s_clk_1Hz <= not s_clk_1Hz;
            else
                count_1Hz <= count_1Hz + 1;
            end if;
        end if;
    end process;
end Behavioral;
