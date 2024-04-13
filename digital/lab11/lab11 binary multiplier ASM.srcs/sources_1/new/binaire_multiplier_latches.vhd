library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;

entity binaire_multiplier_latches is
    Port ( a : in STD_LOGIC_VECTOR (3 downto 0);
           b : in STD_LOGIC_VECTOR (3 downto 0);
           clk: in STD_LOGIC;
           start: in STD_LOGIC;
           data_out : out STD_LOGIC_VECTOR (7 downto 0);
           done: out std_logic);
end binaire_multiplier_latches;

architecture Behavioral of binaire_multiplier_latches is
    type state_type is (T0,T1,T2,T3,T4);
    signal state, next_state: state_type;
    signal count: integer := 0;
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
                    next_state <= T4;
                end if;
            when T4 =>
                next_state <= T0;
         end case;
    end process;
    
    logic: process(state, b, a)
        variable temp_sum: std_logic_vector(8 downto 0);
        variable b_i: STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
        variable sum:  STD_LOGIC_VECTOR (3 downto 0) := (others => '0');
        variable c: std_logic;
    begin
        done <= '0';
        c := '0';
       
        case state is
            when T1 =>
                count <= 4;
                b_i := b;
                sum := (others => '0');
            when T2 =>
                count <= count - 1;
                if b_i(0) = '1' then
                    sum := std_logic_vector(unsigned(sum) + unsigned(a));
                    c := sum(3) and a(3);
                else 
                    sum := sum;
                end if;
                b_i := b_i;
            when T3 =>
                temp_sum := std_logic_vector(shift_right(unsigned(c & sum & b_i), 1));
                sum := temp_sum(7 downto 4);
                b_i := temp_sum(3 downto 0);
            when T4 =>
                done <= '1';
            when others => null;
        end case;
        
        data_out <= sum & b_i;
    end process;
end Behavioral;
