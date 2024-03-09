library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sequence_counter is
    Port ( clk : in STD_LOGIC;
           enable : in STD_LOGIC;
           reset : in STD_LOGIC;
           data_out : out STD_LOGIC_vector(2 downto 0));
end sequence_counter;

architecture Behavioral of sequence_counter is
    signal count : integer range 0 to 5 := 0;
begin
    process(clk, reset)
    begin
        if (enable = '1' and rising_edge(clk)) then
            count <= count + 1;
         end if;
        if (reset = '1') then
            count <= 0;
        end if;
    end process;
 
    process(count)
    begin
        case count is
            when 1 => data_out <= "001";
            when 2 => data_out <= "011";
            when 3 => data_out <= "101";
            when 4 => data_out <= "111";
            when 5 => data_out <= "010";
            when others => data_out <= "000";
        end case;
    end process;
end Behavioral;
