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
    signal servo_clk: STD_LOGIC;
    signal set: STD_LOGIC;
    signal address_data_bus: STD_LOGIC_VECTOR (7 downto 0); 
 
    signal done: STD_LOGIC;
    signal q: STD_LOGIC;
    signal ton : time;
    signal expectedAngle : real;
    constant clk_period : time := 20ms;
    constant servo_clk_period : time := 1960ns;
begin
    servocontroller: entity work.servocontroller port map(
        clk, rst, servo_clk, set, address_data_bus, done, q
    );
    
    -- Clock processes(from utils_package)
    generate_clk(clk, clk_period);
    generate_clk(servo_clk, servo_clk_period);
    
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
    
    -- Test process with array
    process
        variable count: std_logic_vector(7 downto 0):= (others => '0');
        variable counter: natural range 0 to 255 := 0;
    begin
        -- Setup
        expectedAngle <= -90.0;
        setValuesForClockCycle("00000000", '0', '0', address_data_bus, set, rst);
        wait for 0.01 ms; -- Fix set being 0 when bus reader checks
        
        -- Test Reset
        rst <= '1';  -- Assert reset
        wait for 20 ms;
        
        -- Test: 45 degrees
        address_data_bus <= "00000001";
        set <= '1';
        wait for 20 ms;
        address_data_bus <= "01010101";
        wait for 20 ms;
        set <= '0';
        wait for 20 ms;
        expectedAngle <= -30.234;
        wait for 20 ms;
        
        rst <= '0';
        wait for 20ms;
        
        -- Test other address:
        address_data_bus <= "10000000";
        set <= '1';
        wait for 20 ms;
        address_data_bus <= "10001000";
        wait for 20 ms;
        set <= '0';
        wait for 20 ms;
        expectedAngle <= 5.625;
        wait for 20 ms;

        -- Test broadcast 
        address_data_bus <= "11111111";
        set <= '1';
        wait for 20 ms;
        address_data_bus <= "10100100";
        wait for 20 ms;
        set <= '0';
        wait for 20 ms;
        expectedAngle <= 25.313;
        wait for 20 ms;
    
        -- Test all angles
        while counter <= 255 loop
            address_data_bus <= "00000001";
            set <= '1';
            wait for 20ms;
            address_data_bus <= count;  -- Address_data_bus with count value
            wait for 20ms;
            set <= '0';
            wait for 20 ms;
            expectedAngle <= -90.0 + ((180.0/256.0) * real(to_integer(unsigned(count))));
            wait for 20 ms;
            count := std_logic_vector(unsigned(count) + 1);
            counter := counter + 1;
         end loop;
         wait;
    end process;

end Behavioral;
