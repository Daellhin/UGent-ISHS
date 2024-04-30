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
<<<<<<< Updated upstream
=======

-- Test Case
     procedure ApplyTestCase(constant address_data_bus_value : in std_logic_vector(7 downto 0);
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

>>>>>>> Stashed changes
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

        -- Test 1
--        address_data_bus <= "00000001";
--        set <= '1';
--        wait for 20 ms;
--        address_data_bus <= "01010101"; --85 (-30 graden)
--        wait for 20 ms;
--        set <= '0';
--        wait for 20 ms;
        
        -- Test 2
        

--        -- Reset
--        rst <= '1';
--        wait for 10 ms;
--        rst <= '0';
--        wait for 20 ms;
--  end process;
    
--    -- Test case execution
--    process            

        ApplyTestCase("00000001",'1','0', address_data_bus, set, rst);
        ApplyTestCase("01010101", '1','0', address_data_bus, set, rst);
        ApplyTestCase("",'0','0', address_data_bus, set, rst);
        ApplyTestCase("",'0','0', address_data_bus, set, rst);
        ApplyTestCase("",'0','0', address_data_bus, set, rst);
        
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
