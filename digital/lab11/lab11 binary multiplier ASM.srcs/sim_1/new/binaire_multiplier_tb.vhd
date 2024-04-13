library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity binaire_multiplier_tb is
end binaire_multiplier_tb;

architecture Behavioral of binaire_multiplier_tb is
    -- inputs 
    signal a : STD_LOGIC_VECTOR (3 downto 0);
    signal b : STD_LOGIC_VECTOR (3 downto 0);
    signal clk: STD_LOGIC;
    signal start: STD_LOGIC;
    -- outputs
    signal data_out : STD_LOGIC_VECTOR (7 downto 0);
    signal done : std_logic;
begin
    multiplier: entity work.binaire_multiplier port map(
        a, b, clk, start, data_out, done
    );
    
    process begin
        loop
            clk <= '0';
            wait for 5ns;
            clk <= '1';
            wait for 5ns;
        end loop;
    end process;
    
    process begin
        start <= '1'; -- 0
        a <= "0000";
        b <= "0000";
        wait for 10ns;
        start <= '0';
        wait for 180ns;
        start <= '1'; -- 1
        a <= "0000";
        b <= "0001";
        wait for 10ns;
        start <= '0';
        wait for 180ns;
        start <= '1'; --
        a <= "0001";
        b <= "0001";
        wait for 10ns;
        start <= '0';
        wait for 180ns;
        
        start <= '1';
        a <= "0001";
        b <= "0111";
        wait for 10ns;
        start <= '0';
        wait for 180ns;
        
        start <= '1';
        a <= "0101";
        b <= "1011";
        wait for 10ns;
        start <= '0';
        wait for 180ns;         
    end process;

end Behavioral;
