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
    signal WhichTest: integer := 0;


-- Test Case
     procedure SetValuesForClockCycle(constant address_data_bus_value : in std_logic_vector(7 downto 0);
                             constant set_value : in std_logic;
                             constant rst_value : in std_logic;
                             signal address_data_bus: out STD_LOGIC_VECTOR (7 downto 0);
                             signal set: out STD_LOGIC;
                             signal rst: out STD_LOGIC) is
    begin
        address_data_bus <= address_data_bus_value;
        set <= set_value;
        rst <= rst_value;
        wait for 20 ms;
    end procedure;
    

-- Component declaration
    component bus_reader
        port (
            clk : in std_logic;
            rst : in std_logic;
            set : in std_logic;
            address_data_bus : in std_logic_vector (7 downto 0);
            data : out std_logic_vector (7 downto 0);
            done : out std_logic
        );
    end component;

begin
    bus_reader_inst: bus_reader port map( -- explicit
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

        -- Test: Corect operation
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("00000001", '1', '0', address_data_bus, set, rst); -- Set correct adress
        SetValuesForClockCycle("01010101", '1', '0', address_data_bus, set, rst); -- Set data
        SetValuesForClockCycle("01010101", '0', '0', address_data_bus, set, rst); -- Wait for result

        -- Test: Do nothing
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("00000001", '0', '0', address_data_bus, set, rst);  -- Correct adress, no set
        
        -- Test: Correct operation
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("00000001", '1', '0', address_data_bus, set, rst); -- Set correct adress
        SetValuesForClockCycle("10000001", '1', '0', address_data_bus, set, rst); -- Set data
        SetValuesForClockCycle("00000000", '0', '0', address_data_bus, set, rst); -- Wait for result, with empty adressData bus
        
        -- Test: Reset
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("00000000", '0', '1', address_data_bus, set, rst); -- Reset
        wait for 20ms;
        
        -- Test: Correct address with no follow up data
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("00000001", '1', '0', address_data_bus, set, rst); -- Set correct adress
        wait for 60ms;
        
        -- Test: Reset
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("00000000", '1', '1', address_data_bus, set, rst); -- Reset and set
        wait for 20ms;
        
        -- Test: Wrong adress, do nothing
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("00001000", '1', '0', address_data_bus, set, rst); -- Set wrong address
        SetValuesForClockCycle("01011001", '1', '0', address_data_bus, set, rst); -- Set data

        -- Test: Broadcast, corect operation
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("11111111", '1', '0', address_data_bus, set, rst); -- Set broadcast adress
        SetValuesForClockCycle("10100011", '1', '0', address_data_bus, set, rst); -- Set data
        
        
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
