library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity pwm_generator is
    Generic (
            width: positive := 8);
    Port ( servo_clk : in STD_LOGIC;
           data : in STD_LOGIC_VECTOR (width-1 downto 0);
           q : out STD_LOGIC);
end pwm_generator;

architecture Behavioral of pwm_generator is
    constant offset: integer := 637;
    constant period: integer := 10201;

    type state_type is (T0,T1);
    signal state, next_state: state_type := T0;
    -- count register, and signals
    signal countREG: integer;
    signal increase_count: std_logic;
    signal reset_count: std_logic;
    -- data register, and signals
    signal dataREG : std_logic_vector(width-1 downto 0);
    signal read_data: std_logic;
begin
    sync: process(servo_clk)
    begin
        if rising_edge(servo_clk) then
            state <= next_state;
        end if;
    end process;
    
    transitions: process(state, countREG)
    begin
        reset_count <= '0';
        increase_count <= '0';
        read_data <= '0';
        
        case state is
            when T0 =>
                next_state <= T1;
                
                reset_count <= '1';
                read_data <= '1';
            when T1 =>
                if(countREG < period) then
                    next_state <= T1;
                else
                    next_state <= T0;
                end if;
                
                increase_count <= '1';
         end case;
    end process;
    
    output: process(state, countREG)
    begin
        if state = T0 then
            q <= '0';
        elsif state = T1 then
            if countREG < to_integer(unsigned(dataREG)) + offset then
                q <= '1';
            else
                q <= '0';
            end if;
        end if;
    end process;
    
    count_REG: process(servo_clk)
    begin
        if rising_edge(servo_clk) then
            if reset_count = '1' then
                countREG <= 0;
            elsif increase_count = '1' then
                countREG <= countREG + 1;
            end if;
        end if;
    end process;
    
    data_REG: process(servo_clk)
    begin
        if rising_edge(servo_clk) then
            if read_data = '1' then
                dataREG <= data;
            end if;
        end if;
    end process;
end Behavioral;
