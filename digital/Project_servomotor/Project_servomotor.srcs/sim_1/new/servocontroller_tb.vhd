library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity servocontroller_tb is
--  Port ( );
end servocontroller_tb;

architecture Behavioral of servocontroller_tb is
    signal clk: STD_LOGIC;
    signal rst: STD_LOGIC;
    signal servo_clk: STD_LOGIC;
    signal set: STD_LOGIC;
    signal address_data_bus: STD_LOGIC_VECTOR (7 downto 0); 
 
    signal done: STD_LOGIC;
    signal q: STD_LOGIC;

begin
    servocontroller: entity work.servocontroller port map(
        clk, rst, servo_clk, set, address_data_bus, done, q
    );
    
    

end Behavioral;
