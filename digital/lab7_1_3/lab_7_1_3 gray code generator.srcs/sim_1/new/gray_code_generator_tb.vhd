library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity grey_code_generator_tb is    
end grey_code_generator_tb;

architecture Behavioral of grey_code_generator_tb is
    -- inputs
    signal data_in : STD_LOGIC_VECTOR (3 downto 0);
    signal enable : STD_LOGIC; 
    -- outputs
    signal data_out : STD_LOGIC_VECTOR (3 downto 0);
    signal error: STD_LOGIC;
begin
    GCC : entity work.grey_code_generator port map(
       data_in, enable, data_out, error
    );
    process begin
        -- Grey codes: https://electronicsarea.com/gray-code-introduction/
        -- Normale operaties
        enable <= '1';
        data_in <= "0000"; -- 0000
        wait for 10ns;
        data_in <= "0010"; -- 0011
        wait for 10ns;
        data_in <= "0111"; -- 0100
        wait for 10ns;
        data_in <= "0101"; -- 1111
        wait for 10ns;
        data_in <= "1111"; -- 1000
        wait for 10ns;
        
        -- Fout operaties
        data_in <= "X000";
        wait for 10ns;
        data_in <= "0000";
        enable <= '0';
        wait;
    end process;
end Behavioral;
