library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

library xil_defaultlib;
use xil_defaultlib.utils_package.all;
use xil_defaultlib.constants_package.all;

entity bus_reader_tb is
end bus_reader_tb;

-- This testbench verifies the correct operation of the bus reader, 
        -- using a procecess that simplifies the setting of signals
architecture Behavioral of bus_reader_tb is
    signal clk: STD_LOGIC;
    signal rst: STD_LOGIC;
    signal set: STD_LOGIC;
    signal address_data_bus: STD_LOGIC_VECTOR (7 downto 0); 
    signal data: STD_LOGIC_VECTOR (7 downto 0); 
    signal done: STD_LOGIC;
    signal WhichTest: integer := 0;

    -- Procedure to set all values in one clock cycle(20ms)
    procedure SetValuesForClockCycle(
        constant address_data_bus_value : in std_logic_vector(7 downto 0);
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
    -- Clock proces(from utils_package)
    generate_clk(clk, 20 ms);

    process
    begin
        rst <= '0';
        set <= '0';
        address_data_bus <= (others => '0');
        wait for 20.01 ms;  -- Extra 0.1ms, anders word bus data als adress gelezen

        -- Test 1: Correct operation
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("00000001", '1', '0', address_data_bus, set, rst); -- Set correct adress
        SetValuesForClockCycle("01010101", '1', '0', address_data_bus, set, rst); -- Set data
        wait for 20ms; -- Wait for result

        -- Test 2: Short set, preemption
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("00000001", '0', '0', address_data_bus, set, rst);  -- Correct adress, no set
        
        -- Test 3: Correct operation
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("00000001", '1', '0', address_data_bus, set, rst); -- Set correct adress
        SetValuesForClockCycle("10000001", '1', '0', address_data_bus, set, rst); -- Set data
        SetValuesForClockCycle("00000000", '0', '0', address_data_bus, set, rst); -- Wait for result, with empty adressData bus
        
        -- Test 4: Async reset
        wait for 17ms;
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("00000000", '0', '1', address_data_bus, set, rst); -- Reset
        wait for 3 ms; -- Make the tests after this synchrounous again
        wait for 20ms;
        
        -- Test 5: Correct address with no follow up data, preemption
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("00000001", '1', '0', address_data_bus, set, rst); -- Set correct adress
        wait for 60ms;
        
        -- Test 6: Sync reset
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("00000000", '1', '1', address_data_bus, set, rst); -- Reset and set
        wait for 20ms;
        
        -- Test 7: Wrong adress, do nothing
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("00001000", '1', '0', address_data_bus, set, rst); -- Set wrong address
        SetValuesForClockCycle("01011001", '1', '0', address_data_bus, set, rst); -- Set data

        -- Test 8: Broadcast, corect operation
        WhichTest <= WhichTest + 1;
        SetValuesForClockCycle("11111111", '1', '0', address_data_bus, set, rst); -- Set broadcast adress
        SetValuesForClockCycle("10100011", '1', '0', address_data_bus, set, rst); -- Set data
        wait for 20ms; -- Wait for result
        wait for 20ms; -- Show done
        
        std.env.stop;
    end process;

end Behavioral;
