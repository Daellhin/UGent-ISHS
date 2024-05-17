library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

package constants_package is
    constant TOLLERANCE: real := 0.000001;
    
    constant SYSTEM_CLK_PERIOD : time := 10ns;
    constant SERVO_CLK_PERIOD : time := 7878ns; -- Tsc
    constant CLK_PERIOD : time := 20ms;
    
    constant N_OFFSET: integer := 63;
    constant COUNT_PERIOD: integer := (CLK_PERIOD/SERVO_CLK_PERIOD)-2;
end package constants_package;
