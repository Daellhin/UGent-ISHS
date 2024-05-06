library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;
use std.textio.all;
use IEEE.math_real.all;

package utils_package is
    procedure generate_clk(signal clk: out std_logic; constant period : in time);
    function round(number : in real; decimals: in integer) return string;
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
    
    function round(number: in real; decimals: in integer) return string is
        variable scaler : integer;
    begin
        scaler := 10**decimals;
        return integer'image(integer(number)) & "." & integer'image(integer(number*real(scaler)) mod scaler);
    end round;
    
end package body utils_package;