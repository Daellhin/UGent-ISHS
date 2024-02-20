library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity flip_flop_SR is
    port(
        S,R,CLK: in std_logic;
        Q, Qd: out std_logic
    );
end flip_flop_SR;

architecture Behavioral of flip_flop_SR is

begin
    process(S, R, CLK)
    begin
        if(rising_edge(CLK)) then
            if(S = '1') then
                Q <= '1';
            elsif(R = '1') then
                Q <= '0';
            end if;
        end if;
    end process;
end Behavioral;
