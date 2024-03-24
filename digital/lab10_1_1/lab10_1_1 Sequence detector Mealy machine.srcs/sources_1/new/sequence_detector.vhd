library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity sequence_detector is
    Port (
        clk : in std_logic;
        a: in std_logic;
        reset: in std_logic;
        count: out std_logic_vector(3 downto 0);
        y: out std_logic
    );
end sequence_detector;

architecture Behavioral of sequence_detector is
    signal state, next_state: integer range 0 to 15  := 0;
begin
    transition : process(clk)
    begin 
        if rising_edge(clk) then
            if (reset = '1') then
                state <= 0;
            else
                state <= next_state;
            end if; 
        end if;
    end process;
    comb_logic : process (state, a)
    begin   
       if(a = '1') then
            next_state <= state+1;
       else 
            next_state <= state;
       end if;
    end process;
    outputs: process(state, a)
    begin
        count <= std_logic_vector(to_unsigned(state, count'length));
        case state is
            when 0|3|6|9|12|15 => y <= '1';
            when others => y <= '0';
        end case;
    end process;
end Behavioral;
