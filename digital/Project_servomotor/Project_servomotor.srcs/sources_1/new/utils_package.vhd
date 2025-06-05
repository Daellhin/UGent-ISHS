library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;
use std.textio.all;

library xil_defaultlib;
use xil_defaultlib.constants_package.all;

package utils_package is
    procedure generate_clk(signal clk: out std_logic; constant period : in time; constant start_delay: in time:= 0ps);
    procedure println(file file_handle : text; constant string_to_print: in string);
    function angle_from_npos(constant npos: in integer) return real;
end package;

package body utils_package is
    procedure generate_clk(
        signal clk: out std_logic;
        constant period : in time;
        constant start_delay: in time := 0ps
    ) is
    begin
        wait for start_delay;
        loop
            clk <= '1';
            wait for period / 2;
            clk <= '0';
            wait for period / 2;
        end loop;
    end procedure;
    
    procedure println(
        file file_handle: text;
        constant string_to_print : in string
    ) is
         variable row: line;
    begin
        write(row, string_to_print);
        writeline(file_handle,row);
    end procedure;
    
    function angle_from_npos(
        constant npos: in integer
    ) return real is
    begin
        return -90.0+(180.0/255.0*npos);
    end function;
end package body;