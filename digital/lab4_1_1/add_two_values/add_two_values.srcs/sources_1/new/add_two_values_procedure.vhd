library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity add_two_values_procedure is
    Port ( ain : in STD_LOGIC_VECTOR(3 downto 0);
           bin : in STD_LOGIC_VECTOR(3 downto 0);
           sum : out STD_LOGIC_VECTOR(3 downto 0);
           cout : out STD_LOGIC
    );
end add_two_values_procedure;

architecture Behavioral of add_two_values_procedure is
    procedure add_two_values(
         signal ain : in STD_LOGIC_VECTOR(3 downto 0);
         signal bin : in STD_LOGIC_VECTOR(3 downto 0);
         signal sum : out STD_LOGIC_VECTOR(3 downto 0);
         signal cout : out STD_LOGIC
    ) is
        variable s : integer range 0 to 15;
    begin
        s := to_integer(unsigned(ain)) + to_integer(unsigned(bin));
        if s > 15 then
            cout <= '1';
            s := s mod 16;
        else
            cout <= '0';
        end if;
        sum <= std_logic_vector(to_unsigned(s, 4));
    end add_two_values;
begin
    process(ain, bin)
    begin
        add_two_values(ain, bin, sum, cout);
    end process;
end Behavioral;
