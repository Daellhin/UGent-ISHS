library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity servo_clk is
    Port ( clk_100MHz : in STD_LOGIC;
           servo_clk : out STD_LOGIC);
end servo_clk;

-- Servo clock generates a clk with period almost 3937ns
-- Old: F=8.192Mhz->T_in=122.0703125ns->T_out=122.07ns*18=2196ns
-- New: F=25.3860Mhz->T_in=39.37ns->T_out=39.37ns*100=3937ns
architecture Behavioral of servo_clk is
    signal locked : std_logic;
    signal IP_clk_s : std_logic;
    signal servo_clk_internal : std_logic := '0';
    signal count: integer := 0;
    component IP_clk port(
      clk_out1          : out    std_logic;
      locked            : out    std_logic;
      clk_in1           : in     std_logic
     );
    end component;
begin
    CLK_COMP: IP_clk port map (
        IP_clk_s, locked, clk_100MHZ
    );
    
    process(IP_clk_s)
    begin
        if rising_edge(IP_clk_s) then
            if count = 99 then
                count <= 0;
                servo_clk_internal <= not servo_clk_internal;
            else
                count <= count + 1;
            end if;
        end if;
    end process;
    
    servo_clk <= servo_clk_internal;
end Behavioral;
