library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pwm_generator is
    Port ( clk : in STD_LOGIC;
           servo_clk : in STD_LOGIC;
           data : in STD_LOGIC_VECTOR (7 downto 0);
           q : out STD_LOGIC);
end pwm_generator;

architecture Behavioral of pwm_generator is

begin


end Behavioral;
