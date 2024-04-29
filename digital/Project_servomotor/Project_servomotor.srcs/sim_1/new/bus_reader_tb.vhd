library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity bus_reader_tb is
end bus_reader_tb;

architecture Behavioral of bus_reader_tb is
    signal clk: STD_LOGIC;
    signal rst: STD_LOGIC;
    signal set: STD_LOGIC;
    signal address_data_bus: STD_LOGIC_VECTOR (7 downto 0); 
    signal data: STD_LOGIC_VECTOR (7 downto 0); 
    signal done: STD_LOGIC;

begin
    bus_reader: entity work.bus_reader port map( -- explicit
        clk => clk, 
        rst => rst, -- rst
        set => set, -- servo_set
        address_data_bus => address_data_bus, -- servo_data
        data => data, -- connectie 2 ASMs
        done => done -- servo_done
    );

    process 
    begin
        clk <= '1';
        loop
            wait for 10 ms;
            clk <= not clk; 
        end loop;
    end process;

    process
    begin
        rst <= '0';
        set <= '0';
        address_data_bus <= (others => '0');
        wait for 20.01 ms;  -- Extra 0.1ms, anders word bus data als adress gelezen

        -- Test: -30 graden
        address_data_bus <= "00000001";
        set <= '1';
        wait for 20 ms;
        address_data_bus <= "01010101"; --85
        wait for 20 ms;
        set <= '0';
        wait for 20 ms;
        wait for 20 ms;

        -- Reset
        rst <= '1';
        wait for 10 ms;
        rst <= '0';
        wait for 20 ms;
    end process;


    data_check: process (data,address_data_bus)
        begin
        if data = address_data_bus then
            report "Data matches expected output: " & integer'image(to_integer(unsigned(data)));
        else 
            report "Data differs from expected output: " & integer'image(to_integer(unsigned(data)));
        end if;
    end process;

end Behavioral;
