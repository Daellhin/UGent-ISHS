library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use STD.TEXTIO.ALL; 

library xil_defaultlib;
use xil_defaultlib.utils_package.all;

entity servo_clk_tb is
end servo_clk_tb;

-- This testbench verifies the period of the IP_clk
architecture Behavioral of servo_clk_tb is
    signal system_clk: STD_LOGIC;
    signal servo_clk: STD_LOGIC;
    signal duration: time;
    
    constant system_clk_period : time := 10ns;
begin
    servoCLK: entity work.servo_clk port map(
        system_clk, servo_clk
    );
    
    generate_clk(system_clk, system_clk_period);
    
    process
        file out_file: text open write_mode is "servo_clk_tb_output.txt";
        
        variable test_count: integer := 0;
        variable start_time : time;
        variable duration_i : time;
    begin
        -- Measure
        start_time := now;
        wait until rising_edge(servo_clk);
        duration_i := now-start_time;
        
        -- Output test results to file
        println(out_file, "Test "&to_string(test_count)&":");
        println(out_file, "    Duration: "&to_string(duration)&":");
        
        -- Output test results to simulator view
        duration <= duration_i;
        test_count := test_count+1;
    end process;

end Behavioral;
