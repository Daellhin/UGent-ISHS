library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity servocontroller is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           servo_clk : in STD_LOGIC;
           set : in STD_LOGIC;
           address_data_bus : in STD_LOGIC_VECTOR(7 downto 0);
           done : out STD_LOGIC;
           q : out STD_LOGIC);
end servocontroller;

architecture Behavioral of servocontroller is
    signal data: STD_LOGIC_VECTOR(7 downto 0);
begin
    BUS_READER : entity work.bus_reader 
    generic map(
        8, "00000001", "11111111"
    )
    port map(
        clk, rst, set, address_data_bus, data, done
    );

    PWM_GENERATOR: entity work.pwm_generator port map(
        servo_clk, data, q
    );

end Behavioral;
