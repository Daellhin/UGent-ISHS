library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use STD.TEXTIO.ALL;
use IEEE.STD_LOGIC_TEXTIO.ALL;  -- For text file I/O
use IEEE.STD_LOGIC_ARITH.ALL;  -- For arithmetic operations on std_logic_vector
use IEEE.STD_LOGIC_UNSIGNED.ALL;  -- For unsigned arithmetic operations

library xil_defaultlib;
use xil_defaultlib.utils_package.all;

entity pwm_generator_tb is
end pwm_generator_tb;

architecture Behavioral of pwm_generator_tb is
    signal servo_clk: STD_LOGIC;
    signal data : STD_LOGIC_VECTOR (7 downto 0);
    signal q : STD_LOGIC; -- PWM

    constant servo_clk_period : time := 1960ns;
    
begin
    pwm_generator: entity work.pwm_generator port map(
        servo_clk, data, q -- implicit
    );

   -- Clock processes(from utils_package)
    generate_clk(servo_clk, servo_clk_period);
    
    -- Test process
--    process
--    begin
--        loop
        -- Edge values
--            data <= "00000000";
--            wait for 20ms;
--            data <= "10000000";
--            wait for 20ms;
--            data <= "11111111";
--            wait for 20 ms;
         -- Random values
--            data <= "10101010";
--            wait for 20 ms;
--            data <= "10000001";
--            wait for 20 ms;
--            data <= "00000100";
         -- Incorrect data = error (does not want to simulate)
            -- data <= "000010";
            -- wait for 20ms;
            -- data <= "000000001";
            -- wait for 20 ms;
--        end loop;
--    end process;
    
   process is
    file read_file : text;
    variable in_line : line;
    variable data_file : std_logic_vector(7 downto 0);
begin
    file_open(read_file, "Test_vectors.txt", read_mode);
    
    while not endfile(read_file) loop
        readline(read_file, in_line);
        read(in_line, data_file);
        wait for 20 ms;
        data <= data_file;
        --report to_string(data);
    end loop;
    --report "2";
    file_close(read_file);
    wait;
end process;


end Behavioral;
