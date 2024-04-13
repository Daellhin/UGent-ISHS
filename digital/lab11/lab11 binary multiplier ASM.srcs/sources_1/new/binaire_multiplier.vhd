library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;

entity binaire_multiplier is
    Port ( a : in STD_LOGIC_VECTOR (3 downto 0);
           b : in STD_LOGIC_VECTOR (3 downto 0);
           clk: in STD_LOGIC;
           start: in STD_LOGIC;
           data_out : out STD_LOGIC_VECTOR (7 downto 0);
           done: out std_logic
   );
end binaire_multiplier;

architecture Behavioral of binaire_multiplier is
    type state_type is (T0,T1,T2,T3,T4);
    signal state, next_state: state_type;
    -- count register, and signals
    signal countREG: integer range 0 to 4 := 0;
    signal decrease_count: std_logic;
    signal reset_count: std_logic;
    -- product register, and signals. productREG=c&sum&b
    signal productREG: std_logic_vector(8 downto 0);
    signal set_product : std_logic;
    signal add_sum: std_logic;
    signal shift_product: std_logic;
begin
    sync: process(clk)
    begin
        if rising_edge(clk) then
            state <= next_state;
        end if;
    end process;
    
    transitions: process(state, start, countREG)
    begin
        case state is
            when T0 =>
                if(start = '1') then
                    next_state <= T1;
                else
                    next_state <= T0;
                end if;
            when T1 => 
                next_state <= T2;
            when T2 => 
                next_state <= T3;
            when T3 => 
                if(countREG > 0) then
                    next_state <= T2;
                else
                    next_state <= T4;
                end if;
            when T4 =>
                next_state <= T0;
         end case;
    end process;
    
    logic: process(state)
    begin
        done <= '0';
        reset_count <= '0';
        decrease_count <= '0';
        set_product <= '0';
        add_sum <= '0';
        shift_product <= '0';
       
        case state is
            when T1 =>
                reset_count <= '1';
                set_product <= '1';
            when T2 =>
                decrease_count <= '1';
                if productREG(0) = '1' then
                    add_sum <= '1';
                end if;
            when T3 => 
                shift_product <= '1';
            when T4 => 
                done <= '1';
            when others => null;
        end case;
    end process;
    
    count_REG: process(clk)
    begin
        if rising_edge(clk) then
            if reset_count = '1' then
                countREG <= 4;
            elsif decrease_count = '1' then
                countREG <= countREG - 1;
            end if;
        end if;
    end process;
    
    product_REG: process(clk)
    begin
        if rising_edge(clk) then
            if set_product = '1' then
                productREG <= "00000" & b;
            elsif add_sum = '1' then
                -- sum <= sum + a
                -- '0' concatentation to include carry
                productREG(8 downto 4) <= std_logic_vector(unsigned('0' & productREG(7 downto 4)) + unsigned(a));
            elsif shift_product = '1' then
                productREG <= std_logic_vector(shift_right(unsigned(productREG), 1));
            end if;
        end if;
    end process;
    
    data_out <= productREG(7 downto 0);
    
end Behavioral;
