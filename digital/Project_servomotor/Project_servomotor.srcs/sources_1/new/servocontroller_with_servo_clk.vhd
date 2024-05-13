library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity servocontroller_with_servo_clk is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           clk_100MHz : in STD_LOGIC;
           set : in STD_LOGIC;
           address_data_bus : in STD_LOGIC_VECTOR(7 downto 0);
           done : out STD_LOGIC;
           q : out STD_LOGIC);
end servocontroller_with_servo_clk;

architecture Behavioral of servocontroller_with_servo_clk is
    signal servo_clk : std_logic := '0';
begin
    servocontroller: entity work.servocontroller port map(
        clk, rst, servo_clk, set, address_data_bus, done, q
    );
    
    servo_clk_COMP : entity work.servo_clk port map (
        clk_100MHz, servo_clk
    );
    
end Behavioral;
