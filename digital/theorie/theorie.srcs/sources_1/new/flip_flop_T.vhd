library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity flip_flop_T is
     port(
            T,CLK: in std_logic;
            Q, Qd: out std_logic
     );
     
end flip_flop_T;

architecture Behavioral of flip_flop_T is
    
begin
    process(CLK)
        constant unused: std_logic := '0';
        variable a: std_logic := '0';
    begin
        if(rising_edge(CLK)) then
            if(T = '1') then
                 a := not a;
            end if;
        end if;
        Q <= a;
        Qd <= not a;
    end process;
end Behavioral;
