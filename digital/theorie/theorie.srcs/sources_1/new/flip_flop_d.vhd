library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity flip_flop_d is
    Port(
        D, CLK : in  STD_LOGIC;
        Q, Qb : out  STD_LOGIC
    );
end flip_flop_d;

architecture Behavioral of flip_flop_d is

begin
    process(D, CLK)
    begin
        if (rising_edge(CLK)) then 
            Q <= D;
            Qb <= not D;
        end if;
    end process;
end Behavioral;
