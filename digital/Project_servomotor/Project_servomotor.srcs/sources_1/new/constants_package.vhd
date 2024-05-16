library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

package constants_package is
    constant TOLLERANCE: real := 0.000001;
    
    constant SYSTEM_CLK_PERIOD : time := 10ns;
    constant SERVO_CLK_PERIOD : time := 1960ns; -- Tsc
    constant CLK_PERIOD : time := 20ms;
    
    constant N_OFFSET: integer := 637;
    constant COUNT_PERIOD: integer := 10201;
end package constants_package;
