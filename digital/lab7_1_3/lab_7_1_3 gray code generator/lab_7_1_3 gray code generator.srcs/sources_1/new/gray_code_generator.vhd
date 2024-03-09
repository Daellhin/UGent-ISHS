library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity gray_code_generator is
    Port ( data_in : in STD_LOGIC_VECTOR (3 downto 0);
           enable : in STD_LOGIC; 
           data_out : out STD_LOGIC_VECTOR (3 downto 0);
           error: out STD_LOGIC
    );
end gray_code_generator;

architecture Behavioral of gray_code_generator is
begin
    process(enable, data_in)
    begin
        if( enable = '1') then
            case data_in is
                when "0000" => data_out <= "0000"; error <= '0';
                when "0001" => data_out <= "0001"; error <= '0';
                when "0010" => data_out <= "0011"; error <= '0';
                when "0011" => data_out <= "0010"; error <= '0';
                when "0100" => data_out <= "0110"; error <= '0';
                when "0101" => data_out <= "0111"; error <= '0';
                when "0110" => data_out <= "0101"; error <= '0';
                when "0111" => data_out <= "0100"; error <= '0';
                when "1000" => data_out <= "1100"; error <= '0';
                when "1001" => data_out <= "1101"; error <= '0';
                when "1010" => data_out <= "1111"; error <= '0';
                when "1011" => data_out <= "1110"; error <= '0';
                when "1100" => data_out <= "1010"; error <= '0';
                when "1101" => data_out <= "1011"; error <= '0';
                when "1110" => data_out <= "1001"; error <= '0';
                when "1111" => data_out <= "1000"; error <= '0';
                when others => data_out <= "1111"; error <= '1';
            end case;
        else
            data_out <= "1111";
            error <= '1';
        end if;
    end process;
end Behavioral;
