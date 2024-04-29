library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity servocontroller_tb is
--  Port ( );
end servocontroller_tb;

architecture Behavioral of servocontroller_tb is

begin
    servocontroller: entity work.servocontroller port map(
        clk, rst, servo_clk, set, address_data_bus, done, q
    );

end Behavioral;
