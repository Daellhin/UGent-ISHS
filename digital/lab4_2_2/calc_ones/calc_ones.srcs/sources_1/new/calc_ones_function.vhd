library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity calc_ones_function is
    port(
        ain : in STD_LOGIC_VECTOR (7 downto 0);
        number_of_ones : out STD_LOGIC_VECTOR (2 downto 0)
    );
end calc_ones_function;

architecture Behavioral of calc_ones_function is
    function calc_ones(
        ain : STD_LOGIC_VECTOR (7 downto 0)
    )
    return STD_LOGIC_VECTOR is
         variable count : unsigned(2 downto 0) := "000";
    begin
        for i in ain'range loop
            if(ain(i)='1') then
                count := count + 1;
            end if;
        end loop;
        return std_logic_vector(count);
    end function calc_ones;
begin
    process(ain)
    begin
        number_of_ones <= calc_ones(ain);
    end process;
end Behavioral;
