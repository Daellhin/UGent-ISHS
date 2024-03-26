library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;

entity binaire_multiplier is
    Port ( a : in STD_LOGIC_VECTOR (3 downto 0);
           b : in STD_LOGIC_VECTOR (3 downto 0);
           clk: in STD_LOGIC;
           start: in STD_LOGIC;
           data_out : out STD_LOGIC_VECTOR (7 downto 0));
end binaire_multiplier;

architecture Behavioral of binaire_multiplier is
    type state_type is (T0,T1,T2,T3);
    signal state, next_state: state_type;
    signal count: integer := 0;
    signal sum:  STD_LOGIC_VECTOR (3 downto 0);
    signal c: std_logic;
    signal b_i: STD_LOGIC_VECTOR (3 downto 0);
begin
    sync: process(clk)
    begin
        if rising_edge(clk) then
            state <= next_state;
        end if;
    end process;
    
    transitions: process(state, start, count)
    begin
        case state is
            when T0 =>
                if(start = '1') then
                    next_state <= T1;
                else
                    next_state <= T0;
                end if;
            when T1 => next_state <= T2;
            when T2 => next_state <= T3;
            when T3 => 
                if(count > 0) then
                    next_state <= T2;
                else
                    next_state <= T0;
                end if;
         end case;
    end process;
    
    logic: process(state)
        variable temp_sum: std_logic_vector(8 downto 0);
    begin
        b_i <= b_i;
        sum <= sum;
        count <= count;
        case state is
            when T1 =>
                sum <= (others => '0');
                count <= 8;
                c <= '0';
                b_i <= b;
            when T2 =>
                count <= count-1;
                if b_i(0) = '1' then
                    sum <= std_logic_vector(unsigned(sum) + unsigned(a));
                    c <= sum(3) and  a(3);
                end if;
            when T3 =>
                temp_sum := std_logic_vector(shift_right(unsigned(c & sum & b_i), 1));
                sum <= temp_sum(7 downto 4);
                b_i <= temp_sum(3 downto 0);
                c <= '0';
            when others => null;
        end case;
    end process;
    
    data_out <= sum & b_i;

end Behavioral;
