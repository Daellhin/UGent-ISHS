library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use std.textio.all;

library xil_defaultlib;
use xil_defaultlib.utils_package.all;

entity servocontroller_tb is
end servocontroller_tb;

architecture Behavioral of servocontroller_tb is
    signal clk: STD_LOGIC;
    signal rst: STD_LOGIC;
    signal system_clk: STD_LOGIC;
    signal set: STD_LOGIC;
    signal address_data_bus: STD_LOGIC_VECTOR (7 downto 0); 
 
    signal done: STD_LOGIC;
    signal q: STD_LOGIC;
    signal ton : time;
    signal expectedAngle : real;
    constant clk_period : time := 20ms;
    constant system_clk_period : time := 10ns;
    
    procedure setValuesForClockCycle(
        constant address_data_bus_value : in std_logic_vector(7 downto 0);
        constant set_value : in std_logic;
        constant rst_value : in std_logic;
        signal address_data_bus: out STD_LOGIC_VECTOR (7 downto 0);
        signal set: out STD_LOGIC;
        signal rst: out STD_LOGIC
    ) is
    begin
        address_data_bus <= address_data_bus_value;
        set <= set_value;
        rst <= rst_value;
        wait for 20 ms;
    end procedure;
    
begin
    servocontroller: entity work.servocontroller port map(
        clk, rst, system_clk, set, address_data_bus, done, q
    );
    
    -- Clock processes(from utils_package)
    generate_clk(clk, clk_period);
    generate_clk(system_clk, system_clk_period);
    
    process
        variable start_time : time;
        variable end_time : time;
        variable duration : time;
        variable npos: integer;
        variable angle: real;
        variable pwm_count : integer := 0;
        constant tsc : time := 0.00196ms;
        constant noffset: integer := 637;
    begin
        wait until rising_edge(q);
        start_time := now;
        wait until falling_edge(q);
        end_time := now;
        duration := end_time-start_time;
        ton <= duration;
        
        npos := (duration/tsc) - noffset;
        angle := -90.0+(180.0/255.0*real(npos));
        pwm_count := pwm_count+1;
        report "PWM(" & integer'image(pwm_count) &"): " & time'image(duration)&" -> " & round(angle, 2) & "=" & round(expectedAngle, 3);
    end process;

    -- Test process
    process
    begin
        -- Setup
        expectedAngle <= -90.0;
        setValuesForClockCycle("00000000", '0', '0', address_data_bus, set, rst);
        wait for 0.01 ms; -- Fix set being 0 when bus reader checks
        
        -- Test: -30 degrees
        address_data_bus <= "00000001";
        set <= '1';
        wait for 20 ms;
        address_data_bus <= "01010101";
        wait for 20 ms;
        set <= '0';
        wait for 20 ms;
        expectedAngle <= -30.0;
        
        -- Test: preemption then 0 degrees

        wait;
    end process;
end Behavioral;
