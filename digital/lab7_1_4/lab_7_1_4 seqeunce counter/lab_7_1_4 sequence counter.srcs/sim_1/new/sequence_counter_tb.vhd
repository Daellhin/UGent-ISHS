library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.all; 

entity sequence_counter_tb is
end sequence_counter_tb;

architecture Behavioral of sequence_counter_tb is
    -- input
    signal clk : STD_LOGIC;
    signal enable : STD_LOGIC;
    signal reset : STD_LOGIC;
    -- output
    signal data_out : STD_LOGIC_vector(2 downto 0);
begin
    SC : entity work.sequence_counter port map(
        clk, enable, reset, data_out
    );
    process begin
        -- Normal operation
        enable <= '1';
        reset <= '0';
        clk <= '0'; -- 000
        wait for 20ns;
        clk <= '1';
        report integer'image(TO_INTEGER(unsigned(data_out)));
        wait for 20ns;
        clk <= '0';
        wait for 20ns;
        clk <= '1'; -- 001
        report integer'image(TO_INTEGER(unsigned(data_out)));
        wait for 20ns;
        clk <= '0';
        wait for 20ns;
        clk <= '1'; -- 011
        report integer'image(TO_INTEGER(unsigned(data_out)));
        wait for 20ns;
        clk <= '0';
        wait for 20ns;
        clk <= '1'; -- 101
        report integer'image(TO_INTEGER(unsigned(data_out)));
        wait for 20ns;    
        clk <= '0';
        wait for 20ns;
        clk <= '1'; -- 111
        report integer'image(TO_INTEGER(unsigned(data_out)));
        wait for 20ns;
        clk <= '0';
        wait for 20ns;
        clk <= '1'; -- 010
        report integer'image(TO_INTEGER(unsigned(data_out)));
        wait for 20ns;
        clk <= '0';
        wait for 20ns;
        -- Reset
        reset <= '1';
        wait for 20ns;
    end process;
end Behavioral;
