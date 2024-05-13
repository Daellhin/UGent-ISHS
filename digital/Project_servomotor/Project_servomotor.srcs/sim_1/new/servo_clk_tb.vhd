library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

library xil_defaultlib;
use xil_defaultlib.utils_package.all;

entity servo_clk_tb is
end servo_clk_tb;

architecture Behavioral of servo_clk_tb is
    signal system_clk: STD_LOGIC;
    signal servo_clk: STD_LOGIC;
    
    constant system_clk_period : time := 10ns;
begin
    servoCLK: entity work.servo_clk port map(
        system_clk, servo_clk
    );
    
    generate_clk(system_clk, system_clk_period);

end Behavioral;
