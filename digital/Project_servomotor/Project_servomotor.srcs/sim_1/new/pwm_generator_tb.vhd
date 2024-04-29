library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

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

    -- Clock process(from utils_package)
    generate_clk(servo_clk, servo_clk_period);
    
    -- Test process
    process
    begin
        loop
            data <= "00000000";
            wait for 20ms;
            data <= "10000000";
            wait for 20ms;
            data <= "11111111";
            wait for 20 ms;
        end loop;
    end process;

end Behavioral;
