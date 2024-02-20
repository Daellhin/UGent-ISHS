library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TFlipFlop is
    Port ( clk : in STD_LOGIC;
           CE: in STD_LOGIC;
           T : in STD_LOGIC;
           R : in std_logic;
           Q : out STD_LOGIC);
end TFlipFlop;

architecture Behavioral of TFlipFlop is
    signal Q_i: STD_LOGIC := '0';
begin
    process (clk) begin
        if rising_edge(clk) then
            if (R = '0') then
                Q_i <= '0';
            elsif (CE = '1') and (T = '1') then
                Q_i <= not(Q_i);
            else
                Q_i <= Q_i;
            end if;
        end if;
    end process;
    Q <= Q_i;
end Behavioral;
