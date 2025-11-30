library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ROM_16x3 is
    port (
        ROM_addr : in std_logic_vector(3 downto 0); -- bbaa
        ROM_data : out std_logic_vector(2 downto 0)
    );
end entity ROM_16x3;

architecture behavioral of ROM_16x3 is
type rom is array (0 to 2**4 - 1) of std_logic_vector (2 downto 0);

constant MY_ROM : rom := (
 -- lt gt eq 
 0 => "001",  --0000
 1 => "100",  --0001
 2 => "100",  --0010
 3 => "100",  --0011
 4 => "010",  --0100
 5 => "001",  --0101
 6 => "100",  --0110
 7 => "100",  --0111
 8 => "010",  --1000
 9 => "010",  --1001
 10 => "001", --1010
 11 => "100", --1011
 12 => "010", --1100
 13 => "010", --1101
 14 => "010", --1110
 15 => "001"  --1111
); 

begin
    process (ROM_addr)
    begin
        case ROM_addr is
            when "0000" => ROM_data <= MY_ROM(0);
            when "0001" => ROM_data <= MY_ROM(1);
            when "0010" => ROM_data <= MY_ROM(2);
            when "0011" => ROM_data <= MY_ROM(3);
            when "0100" => ROM_data <= MY_ROM(4);
            when "0101" => ROM_data <= MY_ROM(5);
            when "0110" => ROM_data <= MY_ROM(6);
            when "0111" => ROM_data <= MY_ROM(7);
            when "1000" => ROM_data <= MY_ROM(8);
            when "1001" => ROM_data <= MY_ROM(9);
            when "1010" => ROM_data <= MY_ROM(10);
            when "1011" => ROM_data <= MY_ROM(11);
            when "1100" => ROM_data <= MY_ROM(12);
            when "1101" => ROM_data <= MY_ROM(13);
            when "1110" => ROM_data <= MY_ROM(14);
            when "1111" => ROM_data <= MY_ROM(15);
            when others => ROM_data <= "000";
        end case;
    end process;
end behavioral;
