library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity multiplier is
    port(
        clock, Start, co_out, M0: in std_logic;
        Load, Shift, Done, Add: out std_logic
    );
end entity multiplier;

architecture asm_beh of multiplier is
    signal state, next_state: integer range 0 to 3;
begin
    process (clock)is
    begin
        if (rising_edge(clock)) then 
            state <= next_state; 
        end if;
    end process;

    process(Start, co_out, M0, state) is
    begin
        Load <= '0';
        Shift <= '0';
        Add <= '0';
        case state is
            when 0 =>
                if Start = '1' then
                    Load <= '1'; 
                    next_state <= 1;
                else 
                    next_state <= 0;
                end if;
            when 1 =>
                if M0 = '1' then 
                    Add <= '1'; 
                    next_state <= 2;
                else
                    Shift <= '1';
                    if co_out = '1' then
                        next_state <= 3;
                    else
                        next_state <= 1;
                    end if;
                end if;
            when 2 =>
                Shift <= '1';
                if co_out = '1' then
                    next_state <= 3;
                else
                    next_state <= 1;
                end if;
            when 3 => 
                done <= '1';
                next_state <= 0;
        end case;
    end process;
end architecture asm_beh;