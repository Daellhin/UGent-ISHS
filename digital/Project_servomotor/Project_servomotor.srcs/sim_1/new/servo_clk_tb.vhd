library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use STD.TEXTIO.ALL; 

library xil_defaultlib;
use xil_defaultlib.utils_package.all;
use xil_defaultlib.constants_package.all;

entity servo_clk_tb is
end servo_clk_tb;

-- This testbench verifies the period of the IP_clk
architecture Behavioral of servo_clk_tb is
    signal system_clk: STD_LOGIC;
    signal servo_clk: STD_LOGIC;
    signal Tsc: time;
begin
    servoCLK: entity work.servo_clk port map(
        system_clk, servo_clk
    );
    
    generate_clk(system_clk, SYSTEM_CLK_PERIOD);
    
    process
        file out_file: text open write_mode is "servo_clk_tb_output.txt";
        
        variable test_count: integer := 0;
        variable start_time : time;
        variable Tsc_i : time;
    begin
        -- Measure
        start_time := now;
        wait until rising_edge(servo_clk);
        Tsc_i := now-start_time;

        -- Output test results to file
        println(out_file, "Test "&to_string(test_count)&":");
        println(out_file, "    Tsc: "&to_string(Tsc_i, ns));
        println(out_file, "    Ton(0): "&to_string((N_OFFSET+0)*Tsc_i, ns));
        println(out_file, "    Ton(255): "&to_string((N_OFFSET+255)*Tsc_i, ns));
        
        -- Output test results to simulator view
        Tsc <= Tsc_i;
        test_count := test_count+1;
    end process;
    
        -- Apend test report to file
    process
        file out_file : text open append_mode is "servocontroller_tb_output.txt";
    begin
        wait for 1ms;
        println(out_file, "");
        std.env.stop;
    end process;

end Behavioral;
