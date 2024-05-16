library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use STD.TEXTIO.ALL; 
use IEEE.numeric_std.all;

library xil_defaultlib;
use xil_defaultlib.utils_package.all;
use xil_defaultlib.constants_package.all;

-- This testbench verifies the correct operation of the PWM gerator, using a file with test vectors
entity pwm_generator_tb is
end pwm_generator_tb;

architecture Behavioral of pwm_generator_tb is
    signal servo_clk: STD_LOGIC;
    signal data : STD_LOGIC_VECTOR (7 downto 0);
    signal q : STD_LOGIC; -- PWM
    
    signal pwm_duration: time;
    signal angleFromPWM: real := 0.0;
    signal angleFromData: real := 0.0;
    signal previousData : STD_LOGIC_VECTOR (7 downto 0);
    signal successful_tests : integer := 0;
    signal unsuccessful_tests : integer := 0;
    signal test_finished: boolean := false;
begin
    pwm_generator: entity work.pwm_generator port map(
        servo_clk, data, q -- implicit
    );
    
   -- Clock proces (from utils_package)
    generate_clk(servo_clk, SERVO_CLK_PERIOD);
    
   -- Read data from file process
    process is
        -- input file
        file read_file : text;
        variable in_line : line;
        variable data_file : std_logic_vector(7 downto 0);
    begin
        file_open(read_file, "Test_vectors.txt", read_mode);
        
        while not endfile(read_file) loop
            readline(read_file, in_line);
            read(in_line, data_file);
            
            -- Save data for 20 ms for use in validation
            previousData <= data;
            data <= data_file;
            wait for 20 ms;
        end loop;
        previousData <= data;
        wait for 20 ms;
        
        file_close(read_file);
        test_finished <= true;
    end process;
    
    -- Measure and output results to file process
    process
        file out_file: text open write_mode is "pwm_generator_tb_output.txt";
        
        variable test_count: integer := 0;
        variable start_time : time;
        variable pwm_duration_i : time;
        variable npos: integer;
        variable angleFromPWM_i: real;
        variable angleFromData_i: real;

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
        angleFromData_i := -90.0+(180.0/256.0*to_integer(unsigned(previousData)));
        
        -- Output test results to file
        println(out_file, "Test "&to_string(test_count)&":");
        println(out_file, "    Data: "&to_string(previousData)&"  -> "&to_string(angleFromData_i, "%.6f°"));
        println(out_file, "    PWM: "&to_string(pwm_duration_i, ns)&" -> "&to_string(angleFromPWM_i, "%.6f°"));
        if (abs(angleFromPWM_i - angleFromData_i) <= TOLLERANCE) then
            println(out_file, "    Check: OK");
            successful_tests <= successful_tests+1;
        else
           println(out_file, "    Check: Failed, difference="&to_string(angleFromPWM_i-angleFromData_i, "%.6f°"));
           unsuccessful_tests <= unsuccessful_tests+1;
        end if;
        
        -- Output test results to simulator view
        test_count := test_count+1;
        angleFromPWM <= angleFromPWM_i;
        angleFromData <= angleFromData_i;
        pwm_duration <= pwm_duration_i;
    end process;
    
    -- Apend test report to file
    process(test_finished)
        file out_file : text open append_mode is "pwm_generator_tb_output.txt";
    begin
        if test_finished then
            println(out_file, "");
            println(out_file, "Tests finished");
            println(out_file, "    Succesfull: "&to_string(successful_tests));
            println(out_file, "    Unsuccesfull: "&to_string(unsuccessful_tests));
            std.env.stop;
        end if;
    end process;
    
--    -- Alternative test without file
--    process
--    begin
--        loop
--        -- Edge values
--        data <= "00000000";
--        wait for 20ms;
--        data <= "10000000";
--        wait for 20ms;
--        data <= "11111111";
--        wait for 20 ms;
--        -- Random values
--        data <= "10101010";
--        wait for 20 ms;
--        data <= "10000001";
--        wait for 20 ms;
--        data <= "00000100";
--        -- Incorrect data = error (does not simulate)
--         data <= "000010";
--         wait for 20ms;
--         data <= "000000001";
--         wait for 20 ms;
--        end loop;
--    end process;
    
end Behavioral;
