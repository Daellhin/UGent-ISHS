library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pwm_generator_tb is
--  Port ( );
end pwm_generator_tb;

architecture Behavioral of pwm_generator_tb is
    signal servo_clk: STD_LOGIC;
    signal data : STD_LOGIC_VECTOR (7 downto 0);
    signal q : STD_LOGIC;

begin
     pwm_generator: entity work.pwm_generator port map(
        servo_clk, data, q
    );

    process 
    begin
        loop
            servo_clk <= '1';
            wait for 980 ns; -- 1960/2
            servo_clk <= '0';
            wait for 980 ns;
        end loop;
    end process;

    process
    begin
        loop
            data <= "00000000";
            wait for 20ms;
            data <= "10000000";
            wait for 20ms;
            data <= "11111111";
            wait for 20 ms;
        end loop;
    end process;

end Behavioral;
