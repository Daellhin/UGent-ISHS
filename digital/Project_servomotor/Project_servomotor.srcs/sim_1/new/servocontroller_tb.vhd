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
    constant servo_clk_period : time := 1960ns;
    
    signal angleFromPWM: real := 0.0;
    signal successful_tests : integer := 0;
    signal unsuccessful_tests : integer := 0;
    signal test_finished: boolean := false;
begin
    servocontroller: entity work.servocontroller port map(
        clk, rst, system_clk, set, address_data_bus, done, q
    );
    
    -- Clock processes(from utils_package)
    generate_clk(clk, clk_period);
    generate_clk(system_clk, servo_clk_period);
    
--    process
--        variable start_time : time;
--        variable end_time : time;
--        variable duration : time;
--        variable npos: integer;
--        variable angleFromPWM: real;
--        variable pwm_count : integer := 0;
--        constant tsc : time := 0.00196ms;
--        constant noffset: integer := 637;
--    begin
--        wait until rising_edge(q);
--        start_time := now;
--        wait until falling_edge(q);
--        end_time := now;
--        duration := end_time-start_time;
--        ton <= duration;
        
--        npos := (duration/tsc) - noffset;
--        angleFromPWM := -90.0+(180.0/256.0*real(npos));
--        pwm_count := pwm_count+1;
--        report "PWM(" & integer'image(pwm_count) &"): " & time'image(duration)&" -> " & round(angleFromPWM, 2) & "=" & round(expectedAngle, 3);
--    end process;
    
    -- Test process with array
    process
        variable count: std_logic_vector(7 downto 0):= (others => '0');
        variable counter: natural range 0 to 255 := 0;
    begin
        -- Setup
        expectedAngle <= -90.0;
        rst <= '0';
        set <= '0';
        address_data_bus <= (others => '0');
        wait for 20.01 ms;
        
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
         wait for 20 ms;
         test_finished <= true;
    end process;
    
    -- Measure and output results to file process
    process
        file out_file: text open write_mode is "servocontroller_tb_output.txt";
        
        variable test_count: integer := 0;
        variable start_time : time;
        variable pwm_duration_i : time;
        variable npos: integer;
        variable angleFromPWM_i: real;

        constant tsc : time := 0.00196ms;
        constant noffset: integer := 637;
    begin
        -- Measure and calulate values 
        wait until rising_edge(q);
        start_time := now;
        wait until falling_edge(q);
        
        pwm_duration_i := now - start_time;
        npos := (pwm_duration_i/tsc) - noffset;
        angleFromPWM_i := -90.0+(180.0/256.0*npos);
                
        -- Output test results to file
        println(out_file, "Test "&to_string(test_count)&":");
        println(out_file, "    Data: "&to_string(address_data_bus)&"  -> "&to_string(expectedAngle, "%.6f°"));
        println(out_file, "    PWM: "&to_string(pwm_duration_i, ns)&" -> "&to_string(angleFromPWM_i, "%.6f°"));
        if (angleFromPWM_i = expectedAngle) then
            println(out_file, "    Check: OK");
            successful_tests <= successful_tests+1;
        else
           println(out_file, "    Check: Failed, difference="&to_string(angleFromPWM_i-expectedAngle, "%.6f°"));
           unsuccessful_tests <= unsuccessful_tests+1;
        end if;
        
        -- Output test results to simulator view
        test_count := test_count+1;
        angleFromPWM <= angleFromPWM_i;

        ton <= pwm_duration_i;
    end process;
    
    -- Apend test report to file
    process(test_finished)
        file out_file : text open append_mode is "servocontroller_tb_output.txt";
    begin
        if test_finished then
            println(out_file, "");
            println(out_file, "Tests finished");
            println(out_file, "    Succesfull: "&to_string(successful_tests));
            println(out_file, "    Unsuccesfull: "&to_string(unsuccessful_tests));
            std.env.stop;
        end if;
    end process;
    
end Behavioral;
