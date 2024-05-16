library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;
use std.textio.all;
use STD.TEXTIO.ALL;

package utils_package is
    procedure generate_clk(signal clk: out std_logic; constant period : in time);
    procedure println(file file_handle : text; constant string_to_print: in string);
end package utils_package;

package body utils_package is
    procedure generate_clk(
        signal clk: out std_logic;
        constant period : in time
    ) is
    begin
        loop
            clk <= '1';
            wait for period / 2;
            clk <= '0';
            wait for period / 2;
        end loop;
    end generate_clk;
    
    procedure println(
        file file_handle: text;
        constant string_to_print : in string
    ) is
         variable row: line;
    begin
        write(row, string_to_print);
        writeline(file_handle,row);
    end println;
    
end package body utils_package;