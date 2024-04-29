library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

package utils_package is
    procedure generate_clk(signal clk: out std_logic; constant period : in time);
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
end package body utils_package;