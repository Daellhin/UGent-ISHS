library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sequence_detector is
    Port (
        clk : in std_logic;
        a: in std_logic_vector(1 downto 0);
        reset: in std_logic;
        y: out std_logic
    );
end sequence_detector;

architecture Behavioral of sequence_detector is
    type state_type is (S0, S1, W0, W1); 
    signal state, next_state : state_type := S0;
begin
    transition : process(clk)
    begin 
        if rising_edge(clk) then
            if (reset = '1') then
                state <= S0;
            else
                state <= next_state;
            end if; 
        end if;
    end process;
    
    comb_logic : process (state, a)
    begin   
       case state is
            when S0 =>
                case a is
                    when "11"|"10" => next_state <= W1;
                    when others => next_state <= S0;
                end case;
            when S1 =>
                case a is
                    when "01"|"10" => next_state <= W0;
                    when others => next_state <= S1;
                end case;
            when W0 =>
                case a is
                    when "00" => next_state <= S0;
                    when "11" => next_state <= S1;
                    when others => next_state <= W0;
                end case;
            when W1 =>
                case a is
                    when "00" => next_state <= S1;
                    when "01" => next_state <= S0;
                    when others => next_state <= W1;
                end case;
        end case;
    end process;
    
    output: process(state)
    begin
        if (state = S0 or state = W1) then
            y <= '0';
        else
            y <= '1';
        end if;
    end process;
end Behavioral;
