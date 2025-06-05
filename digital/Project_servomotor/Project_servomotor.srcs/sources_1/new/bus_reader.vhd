library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bus_reader is
    Generic (
        width: positive := 8;
        own_adress: std_logic_vector := "00000001";
        broadcast: std_logic_vector := "11111111");
    Port (
        clk : in STD_LOGIC;
        rst : in STD_LOGIC;
        set : in STD_LOGIC;
        address_data_bus : in STD_LOGIC_VECTOR(width-1 downto 0);
        data: out STD_LOGIC_VECTOR(width-1 downto 0);
        done : out STD_LOGIC);
end bus_reader;

architecture Behavioral of bus_reader is 
    type state_type is (T0,T1,T2,T3);
    signal state, next_state: state_type := T0;
    -- adress register, and signals
    signal adressREG : std_logic_vector(width-1 downto 0);
    signal read_adress: std_logic;
    -- data register signals
    signal read_data: std_logic;
    -- done register signals
    signal set_done : std_logic;
    signal reset_done : std_logic;
begin
    sync: process(clk, rst)
    begin
        if rst = '1' then
            state <= T0;
        elsif rising_edge(clk) then
            state <= next_state;
        end if;
    end process;
    
    
    
    transitions: process(state, set, adressREG)
    begin
        read_adress <= '0';
        read_data <= '0';
        set_done <= '0';
        reset_done <= '0';

        case state is
            when T0 => 
                if set = '1' then
                    next_state <= T1;
                    read_adress <= '1';
                    reset_done <= '1';
                else
                    next_state <= T0;
                end if;
             when T1 =>
                if set = '1' and (adressREG = own_adress or adressREG = broadcast) then
                    next_state <= T2;
                    read_data <= '1';
                else
                    next_state <= T0;
                end if;  
             when T2 =>
                next_state <= T3;
                set_done <= '1';
             when T3 =>
                next_state <= T0;
         end case;
    end process;
    
    adress_REG: process(clk, rst)
    begin
        if rst = '1' then
            adressREG <= (others => '0');
        elsif rising_edge(clk) then
            if read_adress = '1' then
                adressREG <= address_data_bus;
            end if;
        end if;
    end process;
    
    data_REG: process(clk, rst)
    begin
        if rst = '1' then
            data <= (others => '0');
        elsif rising_edge(clk) then
            if read_data = '1' then
                data <= address_data_bus;
            end if;
        end if;
    end process;
    
    done_REG: process(clk, rst)
    begin
        if rst = '1' then
            done <= '0';  
        elsif rising_edge(clk) then
            if set_done = '1' then
                done <= '1';
            elsif reset_done = '1' then
                done <= '0';
            end if;
        end if;
    end process;
    
end Behavioral;
